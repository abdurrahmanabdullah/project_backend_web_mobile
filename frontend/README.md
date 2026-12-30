# Website: PHP (Laravel Blade)

Laravel 13 with Blade pages. It has no database: all data comes from the API in `backend/`.
It needs no Node.js or build step.

## Setup

Start the backend first, then:

```bash
composer install
cp .env.example .env
php artisan key:generate
php artisan serve
```

Open http://localhost:8000. `API_URL` in `.env` is the address of the backend.

## Structure

```
app/
  Http/Controllers/   ModuleController runs every list and form; the others are single pages
  Http/Middleware/    Sends visitors to the login page and people to their own area
  Services/
    ApiClient         The only class that calls the backend
    ApiException      Turns API errors into messages and pages
    CurrentUser       The logged-in person and their tokens, kept in the session
config/
  modules.php         Every list and form
  menu.php            The side menu
resources/views/
  components/         Reusable parts: layout, field, table, cell, icon
  auth/ dashboard/ modules/
public/css/app.css    All styles, light and dark
routes/web.php        Every page address
```

## Adding a module

Add a block to `config/modules.php` and a link to `config/menu.php`. That gives you the list, search, paging, create,
edit and delete pages. The API needs the same addresses as the other modules.

## Tests

`php artisan test` runs without the backend.
