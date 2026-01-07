# Makefile for Dockerized Laravel + Nuxt environment

# Default target
.PHONY: help
help:
	@echo "Usage:"
	@echo "  make up               - Build and start all containers"
	@echo "  make down             - Stop and remove all containers (keep volumes)"
	@echo "  make stop             - Stop running containers"
	@echo "  make restart          - Restart containers"
	@echo "  make logs             - Follow logs of Laravel, DB, Nginx"
	@echo "  make logs-all         - Follow logs of all containers including Nuxt"
	@echo "  make composer         - Run composer inside Laravel container"
	@echo "  make migrate          - Run Laravel migrations"
	@echo "  make migrate-fresh    - Drop, migrate and seed the database"
	@echo "  make nuxt             - Start Nuxt dev server"
	@echo "  make nuxt-build       - Build Nuxt for production"
	@echo "  make nuxt-stop        - Stop Nuxt container"
	@echo "  make fix-permissions  - Fix permissions for Laravel, Nuxt, and Docker volumes"

# ----------------------------
# Docker Compose - Laravel + MySQL + Nginx
# ----------------------------

.PHONY: up
up:
	docker compose up -d --build

.PHONY: down
down:
	docker compose down

.PHONY: stop
stop:
	docker compose stop

.PHONY: restart
restart:
	docker compose restart

.PHONY: logs
logs:
	docker compose logs -f app db laravel_nginx

.PHONY: logs-all
logs-all:
	docker compose logs -f

# Run composer inside Laravel container
.PHONY: composer
composer:
	docker compose exec app composer $(filter-out $@,$(MAKECMDGOALS))

# Run Laravel migrations
.PHONY: migrate
migrate:
	docker compose exec app php artisan migrate

# Drop, migrate, and seed database
.PHONY: migrate-fresh
migrate-fresh:
	docker compose exec app php artisan migrate:fresh --seed

# Fix permissions for Laravel, Nuxt, and Docker volumes
.PHONY: fix-permissions
fix-permissions:
	./fix-permissions.sh

# ----------------------------
# Nuxt Frontend
# ----------------------------

# Start Nuxt dev server
.PHONY: nuxt
nuxt:
	docker compose up -d nuxt

# Build Nuxt for production
.PHONY: nuxt-build
nuxt-build:
	docker compose exec nuxt npm run build

# Stop Nuxt container
.PHONY: nuxt-stop
nuxt-stop:
	docker compose stop nuxt
