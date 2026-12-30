# Backend structure

A Laravel 13 REST API with a MySQL database. The website (`frontend/`) and the mobile app (`mobile/`) both use it.
Only the backend touches the database.

```
website (PHP) ──┐
                ├──> backend API ──> MySQL
mobile app ─────┘
```

## Folder tree

```
backend/
  app/
    Enums/              Role: admin or user
    Http/
      Controllers/
        Admin/          One controller per admin module, all built on CrudController
        User/           The employee's own records
        AuthController, ProfileController, TargetController
      Middleware/       EnsureUserIsAdmin
      Requests/         Which input is allowed, one class per form
    Models/             One class per database table
    Notifications/      Emails
    Providers/          Start-up: login limits, email links, API docs
    Services/           Steps that involve more than one table
  bootstrap/app.php     Connects routes, middleware and error handling
  config/               Settings, read from .env
  database/
    migrations/         The tables, in order
    seeders/            First data: statuses and settings
    factories/          Fake users for the tests
  public/               The only folder the web server shows
  routes/api.php        Every URL
  storage/              Logs and cache
  tests/Feature/        Tests that call the API like a real client
```

## How a request travels

Example: `PUT /api/admin/departments/edit/{id}`

1. **`routes/api.php`** finds the controller for the URL.
2. **Middleware** checks the login token (401), then that the user is an admin (403).
3. **`Requests/DepartmentRequest`** checks the input (422 with a message per field).
4. **`Controllers/Admin/DepartmentController`** finds the record (404) and saves it.
5. **`Models/Department`** writes to MySQL and becomes the JSON answer.

## Why each folder exists

**`routes/`** One file lists every URL, grouped by who may use it: public, logged in, admin. A route added to the admin
group is protected automatically.

**`Http/Controllers/`** Turns a request into an answer. `Admin/CrudController` has the list, search, paging, edit form
and delete once. A module only names its model, what to search, and what blocks a delete.

**`Http/Requests/`** Keeps the input rules out of the controllers. Fields without a rule are dropped, so nobody can send
`role: admin` with a profile change. The API docs are built from these rules.

**`Models/`** Describes a table: which fields can be filled, its relations, and what is hidden from answers, such as
passwords.

**`Services/`** For work bigger than saving one record. `AuthService` handles accounts and tokens.
`LateApplicationService` saves an application and notifies people, all or nothing. Simple modules don't need a service.

**`Http/Middleware/`** Checks that run before a controller. Controllers don't check roles themselves.

**`database/migrations/`** The history of the tables. Never edit one that has already run: add a new one.

**`Notifications/`** The verification email. Laravel already includes the password reset email.

## What depends on what

```
routes -> middleware -> controllers -> requests
                             |
                             +-> services -> models -> database
                             +-> models
```

Arrows go one way: a model never uses a controller, and a service never reads the request.

## Login tokens

Login returns two tokens (Laravel Sanctum):

- `accessToken` calls the API and lasts 1 day.
- `refresh_token` can only get a new pair, works once and lasts 30 days.

Changing a password logs out the other devices. Deactivating a user logs them out everywhere.

## Answers

- Lists are a plain JSON array. The total is in the `X-Total-Count` header. Use `?page=2&limit=10&search=text`.
- Errors are `{ "message": "..." }`, plus `errors` per field for invalid input.

| Code | Meaning |
|---|---|
| 401 | Not logged in, or the token ended |
| 403 | Not an admin |
| 404 | Not found |
| 409 | Not possible, for example deleting a department that is in use |
| 422 | Invalid input |
| 429 | Too many login attempts: 10 per minute |

## Adding a module

For example, branches:

1. `php artisan make:migration create_branches_table`, then `php artisan migrate`.
2. `Models/Branch.php`: copy `Holiday.php`.
3. `Requests/BranchRequest.php`: the input rules.
4. `Controllers/Admin/BranchController.php`: copy `HolidayController.php`.
5. `routes/api.php`: add `'branches' => Admin\BranchController::class` to `$forms`.
6. `tests/Feature/AdminTest.php`: add a line to `modules()`.
7. Website: add a block to `frontend/config/modules.php` and a link to `config/menu.php`.

The API docs update by themselves.

## Not built yet

- Nothing records attendance. It can only be listed and deleted.
- An admin can't approve or reject a late application. It stays "Pending".
- Any logged-in user can add a target. To limit it to admins, move the route into the admin group.
