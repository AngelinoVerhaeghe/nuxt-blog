#!/bin/bash

# Fix Laravel storage and cache permissions
echo "Fixing Laravel permissions..."

# Get current user ID and group ID from host
USER_ID=$(id -u)
GROUP_ID=$(id -g)

# Fix app, database, config, routes, bootstrap directories to be writable by both user and www-data
# This ensures files created by artisan (as www-data) can be edited by the host user
docker compose -f ./docker/compose.yml exec -T app chown -R www-data:www-data /var/www/app /var/www/database /var/www/config /var/www/routes /var/www/bootstrap
docker compose -f ./docker/compose.yml exec -T app chmod -R 775 /var/www/app /var/www/database /var/www/config /var/www/routes /var/www/bootstrap

# Fix storage permissions
docker compose -f ./docker/compose.yml exec -T app chown -R www-data:www-data /var/www/storage
docker compose -f ./docker/compose.yml exec -T app chown -R www-data:www-data /var/www/bootstrap/cache

# Set proper permissions
docker compose -f ./docker/compose.yml exec -T app chmod -R 775 /var/www/storage
docker compose -f ./docker/compose.yml exec -T app chmod -R 775 /var/www/bootstrap/cache

# Fix ownership on host side to allow editing
echo "Fixing ownership on host for editable directories..."
sudo chown -R $USER_ID:$GROUP_ID ./backend/app ./backend/database ./backend/config ./backend/routes ./backend/bootstrap

echo "Permissions fixed!"

