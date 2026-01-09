.PHONY: help up start stop down orphans recreate logs artisan shell clean laravel nuxt fix-permissions build

# Run `make help` to see an overview of all commands/utilities

## —— 🐝 Utilities ——————————————————————————————————————————————————————————————
help: ## Outputs this help screen
	@grep -E '(^[a-zA-Z0-9_-]+:.*?##.*$$)|(^##)' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}{printf "\033[32m%-30s\033[0m %s\n", $$1, $$2}' \
		| sed -e 's/\[32m##/[33m/'

## —— 🐳 Docker —————————————————————————————————————————————————————————————————
up:	## Run the project, including all docker containers (Laravel API + Nuxt)
	@echo "Cleaning up any conflicting containers..."
	-docker rm -f laravel_db laravel_app laravel_nginx nuxt_frontend 2>/dev/null || true
	@echo "Starting all containers (Laravel API + Nuxt)..."
	docker compose -f ./docker/compose.yml up -d
	@echo "Waiting for containers to be ready..."
	@sleep 3
	@$(MAKE) fix-permissions

fix-permissions: ## Fix Laravel storage and cache permissions
	@echo "Fixing Laravel permissions..."
	@./fix-permissions.sh

start: ## Start existing containers without recreating (preserves database)
	@echo "Starting existing containers..."
	docker compose -f ./docker/compose.yml start

laravel: ## Start only Laravel API (app, nginx, db)
	@echo "Starting Laravel API services..."
	docker compose -f ./docker/compose.yml up -d app nginx db

nuxt: ## Start only Nuxt frontend
	@echo "Starting Nuxt frontend..."
	docker compose -f ./docker/compose.yml up -d nuxt

clean: ## Remove conflicting containers (laravel_db, laravel_app, laravel_nginx, nuxt_frontend)
	@echo "Removing conflicting containers..."
	-docker rm -f laravel_db laravel_app laravel_nginx nuxt_frontend 2>/dev/null || true
	@echo "Done!"

build: ## Build the project
	docker compose -f ./docker/compose.yml build app
	@echo "Done!"

stop:	## Stop the project, the docker containers won't be removed
	docker compose -f ./docker/compose.yml stop

down:	## Stop the project, the docker containers *will* be removed
	docker compose -f ./docker/compose.yml down

orphans: ## Remove all docker containers that are not in use
	docker compose -f ./docker/compose.yml up -d --remove-orphans

recreate: ## Recreate the project, including all docker containers
	docker compose -f ./docker/compose.yml up -d --force-recreate

logs: ## Tail the logs of all running containers
	docker compose -f ./docker/compose.yml logs -f

artisan: ## Run Laravel Artisan commands
	docker compose -f ./docker/compose.yml exec app php artisan $(filter-out $@,$(MAKECMDGOALS))

shell: ## Enter the PHP container (app)
	docker compose -f ./docker/compose.yml exec app bash	
			