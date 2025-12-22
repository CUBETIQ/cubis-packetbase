#!/bin/sh
set -e

# Change to PocketBase directory
cd /pb

# Check if superuser environment variables are set
if [ -n "$POCKETBASE_ADMIN_EMAIL" ] && [ -n "$POCKETBASE_ADMIN_PASSWORD" ]; then
    echo "Checking for existing superuser..."
    
    # Only create superuser if it doesn't exist (first run)
    if [ ! -f "/pb/pb_data/data.db" ]; then
        echo "Creating initial superuser: $POCKETBASE_ADMIN_EMAIL"
        ./pocketbase superuser create "$POCKETBASE_ADMIN_EMAIL" "$POCKETBASE_ADMIN_PASSWORD" --no-interaction || true
    else
        echo "Database already exists, skipping superuser creation."
    fi
fi

# Start PocketBase
echo "Starting PocketBase..."
exec ./pocketbase serve --http=0.0.0.0:8080
