#!/bin/bash

# chmod +x setup.sh

# Happy Dot mini CMS - Complete installation and setup script
# Used for Docker development setup and VPS deployment preparation

set -e  # Stop script if any command fails

echo ""
echo "================================================"
echo "  Happy Dot Mini CMS - Complete Installation"
echo "================================================"
echo ""

# Function to generate APP_SECRET
generate_secret() {
    openssl rand -hex 16 2>/dev/null || head -c 16 /dev/urandom | xxd -p
}

service_enabled() {
    docker compose config --services 2>/dev/null | grep -qx "$1"
}

ensure_sqlite_database_file() {
    local database_suffix="$1"
    local reset_database="${2:-false}"

    if [ "$reset_database" = "true" ]; then
        docker compose exec -T php sh -lc "mkdir -p var/data && rm -f var/data/happy_dot-mini-cms${database_suffix}.db && touch var/data/happy_dot-mini-cms${database_suffix}.db && chown 1000:1000 var/data/happy_dot-mini-cms${database_suffix}.db"
    else
        docker compose exec -T php sh -lc "mkdir -p var/data && touch var/data/happy_dot-mini-cms${database_suffix}.db && chown 1000:1000 var/data/happy_dot-mini-cms${database_suffix}.db"
    fi
}

# 0. Check prerequisites
echo "Step 0: Checking prerequisites..."
if ! command -v docker > /dev/null 2>&1; then
    echo "❌ Docker is not installed! Please install Docker."
    exit 1
fi

if ! docker compose version > /dev/null 2>&1; then
    echo "❌ Docker Compose is not available! Please install Docker Compose."
    exit 1
fi

echo "✓ Docker and Docker Compose are installed"
echo ""

# 1. Create/check .env.local file
echo "Step 1: Checking .env.local file..."
if [ ! -f .env.local ]; then
    echo "⚠️  .env.local does not exist! Creating new file..."

    # Generate APP_SECRET
    APP_SECRET=$(generate_secret)

    cat > .env.local << EOF
###> symfony/framework-bundle ###
APP_ENV=dev
APP_SECRET=${APP_SECRET}
APP_DEBUG=true
###< symfony/framework-bundle ###

###> doctrine/doctrine-bundle ###
# SQLite is the default local database
DATABASE_URL="sqlite:///%kernel.project_dir%/var/data/happy_dot-mini-cms.db"
APP_ENV=dev
APP_DEBUG=true
#
# Optional MariaDB/MySQL configuration for Docker development.
# Uncomment and adjust if you want to use a database container instead of SQLite.
# DATABASE_URL=mysql://root:pass1234@mariadb-happy_dot_mini_cms:3306/happy_dot_mini_cms_dev
###< doctrine/doctrine-bundle ###

###> symfony/mailer ###
# Mailpit for local email testing
MAILER_DSN=smtp://mailpit-happy_dot_mini_cms:1025
###< symfony/mailer ###
EOF
    echo "✓ Created .env.local file with basic configuration"
    echo "  ⚠️  IMPORTANT: Set RECAPTCHA3_KEY and RECAPTCHA3_SECRET if using contact forms!"
    echo "  ⚠️  IMPORTANT: Add OPENAI_API_KEY if using AI features!"
    echo ""
else
    echo "✓ .env.local already exists"

    # Check if APP_SECRET exists
    if ! grep -q "APP_SECRET=" .env.local || grep -q "APP_SECRET=$" .env.local || grep -q "APP_SECRET=\"\"" .env.local; then
        echo "⚠️  APP_SECRET is not set. Generating new one..."
        APP_SECRET=$(generate_secret)
        
        if grep -q "APP_SECRET=" .env.local; then
            # Replace existing empty APP_SECRET
            sed -i "s/^APP_SECRET=.*/APP_SECRET=${APP_SECRET}/" .env.local
        else
            # Add APP_SECRET if it doesn't exist
            echo "APP_SECRET=${APP_SECRET}" >> .env.local
        fi
        echo "✓ APP_SECRET has been generated and added to .env.local"
    fi
    echo ""
fi

# Ensure the SQLite data directory exists before running Doctrine commands.
mkdir -p var/data
echo "✓ SQLite data directory is ready"
echo ""

# 2. Start Docker containers
echo "Step 2: Starting Docker containers..."
echo "  (This may take a few minutes on first run)"
docker compose up --build -d
echo "✓ Docker containers started"
echo ""

# 3. Optional MariaDB service check
if service_enabled mariadb; then
    echo "Step 3: Waiting for MariaDB to be ready..."
    echo "  Checking MariaDB connection..."
    MAX_TRIES=30
    COUNTER=0
    until docker compose exec -T mariadb mariadb -uroot -ppass1234 -e "SELECT 1" >/dev/null 2>&1; do
        COUNTER=$((COUNTER + 1))
        if [ $COUNTER -gt $MAX_TRIES ]; then
            echo "❌ MariaDB did not become available after ${MAX_TRIES} attempts"
            echo "   Check container status: docker compose ps"
            echo "   Check logs: docker compose logs mariadb"
            exit 1
        fi
        echo "  Waiting for MariaDB... (attempt ${COUNTER}/${MAX_TRIES})"
        sleep 2
    done
    echo "✓ MariaDB is ready and accepting connections"
else
    echo "Step 3: MariaDB is not enabled, skipping database-container wait."
fi
echo ""

# 4. Install Composer dependencies
echo "Step 4: Installing Composer dependencies..."
if [ ! -d "vendor" ] || [ ! -f "vendor/autoload.php" ]; then
    echo "  Installing Composer packages..."
    docker compose exec -T php composer install --no-interaction --optimize-autoloader
    echo "✓ Composer dependencies installed"
else
    echo "  Vendor directory exists, updating dependencies..."
    docker compose exec -T php composer install --no-interaction --optimize-autoloader
    echo "✓ Composer dependencies updated"
fi
echo ""

# 5. Create development database
echo "Step 5: Creating development database..."
if service_enabled mariadb; then
    docker compose exec -T php bin/console doctrine:database:create --if-not-exists
    echo "✓ Database 'happy_dot-mini-cms_dev' created (or already exists)"
else
    ensure_sqlite_database_file ""
    echo "✓ SQLite development database file created (or already exists)"
fi
echo ""

# 6. Run migrations on development database
echo "Step 6: Running migrations on development database..."
docker compose exec -T php bin/console doctrine:migrations:migrate --no-interaction
echo "✓ Migrations executed on development database"
echo ""

# 7. Load fixtures (initial data)
echo "Step 7: Loading fixtures (initial data)..."
if docker compose exec -T php bin/console list | grep -q "doctrine:fixtures:load"; then
    echo "  Loading fixtures into development database..."
    if docker compose exec -T php bin/console doctrine:fixtures:load --no-interaction 2>/dev/null; then
        echo "✓ Fixtures loaded into development database"
    else
        echo "⚠️  Fixtures command available but no fixtures found or failed to load"
    fi

else
    echo "⚠️  Doctrine fixtures bundle not installed (install with: composer require --dev doctrine/doctrine-fixtures-bundle)"
fi
echo ""

# 10. Install assets dependencies
echo "Step 10: Installing assets dependencies..."
docker compose exec -T php bin/console importmap:install
echo "✓ Assets dependencies installed"
echo ""

# 11. Compile frontend assets
echo "Step 11: Compiling frontend assets..."
docker compose exec -T php bin/console asset-map:compile
echo "✓ Assets compiled"
echo ""

# 12. Clear cache
echo "Step 12: Clearing cache..."
docker compose exec -T php bin/console cache:clear
docker compose exec -T php bin/console cache:warmup
echo "✓ Cache cleared and warmed up"
echo ""

# 13. Set permissions (for Linux/Mac)
echo "Step 13: Setting permissions..."
if [[ "$OSTYPE" != "msys" && "$OSTYPE" != "win32" ]]; then
    chmod -R 777 var/ 2>/dev/null || true
    echo "✓ Permissions set"
else
    echo "✓ Windows detected, skipping chmod"
fi
echo ""

echo "================================================"
echo "  ✅ Installation completed successfully!"
echo "================================================"
echo ""
echo "🎉 Application is ready to use!"
echo ""
echo "Access points:"
echo "  🌐 Web application:   http://localhost:8080"
echo "  📊 Admin Dashboard:   http://localhost:8080/admin"
echo "  📧 Mailpit (email):   http://localhost:8025"
echo ""
echo "Database:"
echo "  Default local database: SQLite at var/data/happy_dot-mini-cms.db"
if service_enabled mariadb; then
    echo "  Optional MariaDB/MySQL: enabled in docker-compose"
    echo "  Dev Database:           happy_dot-mini-cms_dev"
fi
echo ""
echo "Useful scripts:"
echo "  ./up.sh                    - Start containers"
echo "  ./down.sh                  - Stop containers"
echo "  ./migrations-migrate.sh    - Run migrations"
echo "  ./asset-map-compile.sh     - Compile assets"
echo "  ./test.sh                  - Run tests"
echo "  ./clear-cache.sh           - Clear cache"
echo "  ./qa.sh                    - Code quality checks (PHPStan, CS-Fixer)"
echo ""