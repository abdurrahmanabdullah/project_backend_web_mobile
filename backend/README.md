# Backend: Laravel REST API

Laravel 13, PHP 8.3 or newer, MySQL 8. The structure is explained in [analyze project.md](analyze%20project.md).

## Setup

1. Create an empty MySQL database called `first_db`.
2. Run `composer install`.
3. Copy `.env.example` to `.env` and set `DB_USERNAME` and `DB_PASSWORD`.
4. Run:

```bash
php artisan key:generate
php artisan migrate --seed
php artisan serve
```

The API runs at http://localhost:3500/api and its documentation at http://localhost:3500/api/docs.
The first account that registers becomes the admin.

## Commands

| Command | What it does |
|---|---|
| `php artisan serve` | Start the API |
| `php artisan migrate` | Apply new database changes |
| `php artisan make:migration create_x_table` | Start a new database change |
| `php artisan test` | Run the tests on a temporary in-memory database |
| `vendor/bin/pint` | Format the code |

## Production

Set `APP_ENV=production` and `APP_DEBUG=false`. New accounts then have to confirm their email, and the API
documentation is closed. Run `php artisan schedule:run` every minute to clean up expired login tokens.
