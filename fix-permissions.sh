#!/bin/bash
# fix-permissions.sh
# Fix permissions for Laravel, Nuxt, and Docker volumes

echo "Fixing Docker socket permissions..."
# Make sure your user can access Docker
sudo chown $USER:docker /var/run/docker.sock
sudo chmod 660 /var/run/docker.sock

echo "Fixing Laravel folders..."
sudo chown -R $USER:$USER backend/storage backend/bootstrap/cache
sudo chmod -R u+rwX backend/storage backend/bootstrap/cache

echo "Fixing Nuxt folder..."
sudo chown -R $USER:$USER client/.nuxt
sudo chmod -R u+rwX client/.nuxt

echo "Fixing Docker volumes (if any)..."
sudo chown -R $USER:$USER docker/volumes

echo "All permissions fixed! You should now be able to run Docker, Nuxt, and Artisan without sudo."
