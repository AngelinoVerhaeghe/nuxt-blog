# Nuxt Blog (Nuxt + Laravel API + Filament)

Full-stack blog project:

- **Frontend**: Nuxt (running on port `3000`)
- **Backend API**: Laravel (running on port `8000`)
- **Admin panel**: Filament (Laravel) at `/admin`
- **Dev environment**: Docker Compose + Makefile helpers

## URLs

- **Nuxt**: `http://localhost:3000`
- **Blog**: `http://localhost:3000/blog`
- **Laravel API**: `http://localhost:8000/api`
- **Filament Admin**: `http://localhost:8000/admin`
- **API (posts)**:
  - `GET http://localhost:8000/api/v1/posts`
  - `GET http://localhost:8000/api/v1/posts/{slug}`

## Quick start (Docker)

### 1) Start everything

```bash
make up
```

### 2) Run migrations + seed demo data

```bash
make artisan migrate
make artisan db:seed
```

### Admin credentials (seeded)

When you run `db:seed`, a fixed Filament admin user is created (or kept):

- **Email**: `admin@admin.com`
- **Password**: `test123`

### 3) Open the apps

- Nuxt: `http://localhost:3000`
- Admin: `http://localhost:8000/admin`

## Useful Make commands

```bash
make up            # start all containers
make stop          # stop containers (keeps data)
make down          # stop + remove containers
make logs          # tail logs
make artisan ...   # run php artisan inside container (e.g. make artisan migrate)
make shell         # bash into laravel app container
make nuxt          # start only nuxt container
make laravel       # start only laravel containers (app, nginx, db)
```

## Nuxt API proxy (important)

The Nuxt app uses a same-origin proxy to avoid Docker hostnames in the browser:

- Browser calls: `http://localhost:3000/api/...`
- Nuxt server proxies to: `http://laravel_nginx/...` (inside Docker)

Proxy implementation: `client/server/api/[...path].ts`.

## Blog content & images

- Blog posts are created/edited in **Filament** and stored in Laravel.
- Nuxt reads blog posts from the public API.
- Seed data uses `placehold.co` for `featured_image` URLs (some environments can’t resolve `via.placeholder.com`).

## Project structure

```text
.
├─ backend/        # Laravel API + Filament
├─ client/         # Nuxt frontend (app/)
└─ docker/         # docker compose + php/nginx/mysql config
```

## Notes

- Default DB in Laravel `.env.example` is SQLite (`DB_CONNECTION=sqlite`).
- If you use Filament uploads, run `php artisan storage:link` in the Laravel container:

```bash
make artisan storage:link
```
