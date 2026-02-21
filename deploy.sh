#!/bin/bash
set -e # Exit immediately if a command fails

echo
echo "===== Starting Deployment ====="
SITE_DIR=$(pwd)

# --- Pick PHP 8.4 CLI binary (Hostinger/CloudLinux alt-php) ---
PHP_BIN=""
if [ -x "/opt/alt/php84/usr/bin/php" ]; then
  PHP_BIN="/opt/alt/php84/usr/bin/php"
elif command -v php84 >/dev/null 2>&1; then
  PHP_BIN="$(command -v php84)"
elif command -v lsphp84 >/dev/null 2>&1; then
  PHP_BIN="$(command -v lsphp84)"
else
  echo "❌ PHP 8.4 CLI binary not found. CLI 'php' is: $(php -v | head -n1)"
  echo "   Try: ls -l /opt/alt/php84/usr/bin/php"
  exit 1
fi

echo "Using PHP binary: $PHP_BIN"
$PHP_BIN -v | head -n2

# --- Composer command (force it to run under PHP 8.4) ---
COMPOSER_BIN="$HOME/bin/composer"
if [ ! -x "$COMPOSER_BIN" ]; then
  # fallback if composer is somewhere else
  if command -v composer >/dev/null 2>&1; then
    COMPOSER_BIN="$(command -v composer)"
  else
    echo "❌ Composer not found at ~/bin/composer and not in PATH"
    exit 1
  fi
fi

# Detect DB driver from .env.local or .env
DB_URL_RAW=$(grep -E '^DATABASE_URL=' .env.local .env 2>/dev/null | head -n1 | cut -d= -f2- | tr -d '"')
DB_DRIVER="unknown"
if [[ "$DB_URL_RAW" == sqlite* ]]; then
    DB_DRIVER="sqlite"
elif [[ "$DB_URL_RAW" == mysql* ]]; then
    DB_DRIVER="mysql"
fi

echo
echo "Using DATABASE_URL: $DB_URL_RAW"
echo "Detected DB driver: $DB_DRIVER"

echo
echo "1. Pulling latest changes..."
git pull origin main || { echo "⚠️ Warning: Failed to pull from git (may not be initialized or available)"; }

echo
echo "2. Installing dependencies..."
$PHP_BIN "$COMPOSER_BIN" install --no-dev --optimize-autoloader --prefer-dist --ignore-platform-reqs || {
  echo "Failed to install dependencies"; exit 1;
}

# Verify that vendor directory exists
if [ ! -d "vendor" ]; then
    echo "❌ Vendor directory not found after composer install!"
    exit 1
fi

echo "   ✓ Dependencies installed successfully"

echo
echo "3. Clearing and warming up cache..."
$PHP_BIN bin/console cache:clear --env=prod --no-debug || {
    echo "❌ Failed to clear cache"
    exit 1
}
$PHP_BIN bin/console cache:warmup --env=prod --no-debug || {
    echo "❌ Failed to warm up cache"
    exit 1
}

echo
echo "4. Installing import maps and compiling assets..."
echo "   - Running importmap:install..."
$PHP_BIN bin/console importmap:install --env=prod || echo "⚠️ Importmap warning - continuing anyway"
echo "   - Compiling assets..."
$PHP_BIN bin/console asset-map:compile --env=prod || echo "⚠️ Asset compilation warning - continuing anyway"

echo
echo "5. Preparing database and running migrations..."

# --- SQLite specific ---
if [ "$DB_DRIVER" = "sqlite" ]; then
    echo "   - SQLite detected, preparing DB file and directory..."

    SQLITE_DB_PATH="$SITE_DIR/var/data/happy_dot-web.db"  # Adjust path as needed

    mkdir -p "$SITE_DIR/var/data"

    if [ ! -f "$SQLITE_DB_PATH" ]; then
        echo "   - Creating SQLite database file at $SQLITE_DB_PATH"
        touch "$SQLITE_DB_PATH"
    fi

    # Hostinger shared hosting: owner has rwx, group/others have rx for dirs, rw for db file
    chmod 755 "$SITE_DIR/var" "$SITE_DIR/var/data" || true
    chmod 644 "$SQLITE_DB_PATH" || true
fi
# --- end SQLite specific ---

if [ -d migrations ] && [ "$(ls -A migrations)" ]; then
    echo "   - Running migrations..."
    $PHP_BIN bin/console doctrine:migrations:migrate --env=prod --no-interaction || {
        echo "❌ Migration failed! Please check migration files."
        exit 1
    }

    echo "   - Verifying database..."
    $PHP_BIN bin/console doctrine:schema:validate --env=prod || {
        echo "⚠️ Database schema not in sync."
        echo "   - Updating schema automatically..."
        $PHP_BIN bin/console doctrine:schema:update --force --env=prod || {
            echo "❌ Schema update failed!"
            exit 1
        }
    }
fi

echo
echo "6. Setting up public_html symlinks..."
mkdir -p public_html

# Remove existing symlinks
find public_html -type l -delete

# Create symlinks for all files and directories in public
for item in public/*; do
    base_name=$(basename "$item")
    ln -sf "$SITE_DIR/$item" "$SITE_DIR/public_html/$base_name"
done

# Also link any hidden files (like .htaccess)
for item in public/.*; do
    if [ -f "$item" ]; then
        base_name=$(basename "$item")
        ln -sf "$SITE_DIR/$item" "$SITE_DIR/public_html/$base_name"
    fi
done

echo
echo "7. Setting proper permissions..."
chmod -R 755 var/ || true
chmod -R 755 public/ public_html/ || true

if [ -f "$SITE_DIR/var/data/happy_dot-web.db" ]; then
    chmod 644 "$SITE_DIR/var/data/happy_dot-web.db" || true
fi

echo
echo "===== Deployment Complete ====="
echo
echo "Deployed on: $(date)"
echo "Current branch: $(git branch --show-current)"
echo "Last commit: $(git log -1 --pretty=%B)"
echo