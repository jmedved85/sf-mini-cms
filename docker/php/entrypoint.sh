#!/bin/bash
set -euo pipefail

APP_DIR="/var/www/html"
VAR_DIR="$APP_DIR/var"
DATA_DIR="$VAR_DIR/data"
UPLOADS_DIR="$VAR_DIR/uploads"

# Create necessary directories if they don't exist
mkdir -p "$DATA_DIR" "$UPLOADS_DIR"

# If we are root, set ownership (the user inside the container is www-data with UID=1000)
if [ "$(id -u)" = "0" ]; then
  chown -R www-data:www-data "$VAR_DIR" || true
fi

# Directories: rwx for owner+group (recursively for var/)
chmod -R 770 "$VAR_DIR" || true

# DB files: rw for owner+group
find "$DATA_DIR" -type f -name '*.db' -exec chmod 660 {} \; 2>/dev/null || true

exec "$@"