#!/bin/bash

# Fix Laravel storage and cache permissions
echo "Fixing Laravel permissions..."

# Fix storage permissions
docker compose -f ./docker/compose.yml exec -T app chown -R www-data:www-data /var/www/storage
docker compose -f ./docker/compose.yml exec -T app chown -R www-data:www-data /var/www/bootstrap/cache

# Set proper permissions
docker compose -f ./docker/compose.yml exec -T app chmod -R 775 /var/www/storage
docker compose -f ./docker/compose.yml exec -T app chmod -R 775 /var/www/bootstrap/cache

echo "Permissions fixed!"

