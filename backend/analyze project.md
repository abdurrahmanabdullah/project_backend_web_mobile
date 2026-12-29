# Backend: project structure

This is the API for the time and attendance app. The website (`frontend/`) and the mobile app (`mobile/`) both get their data from it.

**Stack:** NestJS 10, TypeScript, PostgreSQL through TypeORM, JWT login with Passport, Swagger, Nodemailer.

- Sections 1 to 5 describe the code **as it is today**.
- Section 6 reviews how well it is organized and proposes a better layout. That layout has **not** been applied yet.
- Section 7 lists bugs found while reading the code.

---

## 1. Folder tree

```text
backend/
├── src/
│   ├── main.ts               starts the server
│   ├── app.module.ts         root module, connects everything
│   ├── auth/                 login, tokens, access control
│   ├── user/                 own profile, and user management by admins
│   ├── modules/              admin features, 21 folders
│   ├── entities/             database tables as classes
│   ├── migrations/           scripts that create the tables
│   ├── database/migrations/  old leftover, not used
│   ├── mail/                 sends emails
│   ├── common/               shared decorators, paging, Swagger docs
│   └── utils/                shared text helpers
├── test/                     end-to-end test
├── typeorm.config.ts         database connection
├── .env                      port, secrets, mail and database settings
├── backend.Dockerfile        production image
└── dist/                     build output, never edit by hand
```

---

## 2. How a request moves through the folders

Example: an admin renames a department with `PUT /api/admin/departments/edit/:id`.

```text
Client
  │  Authorization: Bearer <token>
  ▼
main.ts                         adds the /api prefix, CORS, body parsing
  ▼
auth/middleware                 reads the token and loads the user, if there is one
  ▼
auth/guards/jwt-auth.guard      no valid token → 401 (runs jwt.strategy)
  ▼
ValidationPipe + dtos/          wrong or unknown fields → 400
  ▼
*.controller.ts                 matches the URL, calls the service
  ▼
*.service.ts                    does the work
  ▼
Repository + entities/          turns it into SQL
  ▼
PostgreSQL
```

The result returns the same way and is sent as JSON.

Each layer has one job. The controller knows about HTTP but not the database, and the service knows about the database but not HTTP. You can change one without breaking the other.

---

## 3. What each folder does, and why it exists

### `main.ts`: startup
Creates the app and sets the rules for every request: the `/api` prefix, validation, CORS, cookies, Swagger and the port (`PORT`, or 80 if not set).

**Why separate:** these rules apply everywhere, so they are set once instead of in each feature.

### `app.module.ts`: root module
Loads `.env`, opens the database connection and registers the modules. It also makes `JwtAuthGuard` global, so **every route needs a login unless it is marked `@Public()`**.

**Why it matters:** NestJS only knows about modules that can be reached from here. A feature that is not registered returns 404.

### `auth/`: who you are and what you may do

| Part | Job |
|---|---|
| `auth.controller.ts`, `auth.service.ts` | Login, register, forgot/reset password, verify email, logout, refresh token |
| `strategies/jwt.strategy.ts` | Checks the token and loads its user from the database |
| `guards/jwt-auth.guard.ts` | Blocks requests without a valid token |
| `guards/roles.guard.ts` | Blocks users who don't have the required role |
| `guards/email-verified.guard.ts` | Blocks unverified users (not used anywhere) |
| `decorators/` | `@Public()`, `@Roles()`, `@GetUser()` |
| `middleware/auth.middleware.ts` | Loads the user early; repeats work the strategy already does |
| `dtos/`, `enums/`, `interfaces/` | Input rules, role names, types |

**Why separate:** every feature needs access control. Keeping it in one place means one version to check and fix.

**Tokens:** the access token lasts 1 day and the refresh token 30 days. Only a hash of the refresh token is stored.

### `user/`: user accounts
- `/api/users/me`: anyone logged in can view and update their profile or change their password.
- `/api/users` and `/api/users/:id`: admins only. This is the only controller that uses `RolesGuard`.
- `services/user-registration.service.ts` creates accounts. The first account ever created becomes the admin.

**Why separate from `auth/`:** `auth` proves who someone is; `user` manages their data. `auth` uses `user` to register accounts and load users.

### `modules/`: admin features
Each folder is one admin screen. They all have the same shape:

```text
admin-department/
├── admin-department.module.ts       connects the files below
├── admin-department.controller.ts   URLs
├── admin-department.service.ts      logic and queries
└── dtos/                            allowed input
```

`admin-dashboard` is the only one without a `dtos/` folder, because it takes no input.

| Feature | Folders | Actions |
|---|---|---|
| Dashboard | `admin-dashboard` | View |
| Departments | `admin-department`, `-create`, `-edit` | List, create, edit, delete |
| Designations | `admin-designation`, `-create`, `-edit` | List, create, edit, delete |
| Work schedules | `admin-work-schedule`, `-create`, `-edit` | List, create, edit, delete |
| Holidays | `admin-holiday`, `-create`, `-edit` | List, create, edit, delete |
| Statuses | `admin-status`, `admin-application-status-create`, `admin-application-status-edit` | List, create, edit, delete |
| Attendance | `admin-daily-attendance` | List, delete |
| Late applications | `admin-late-application` | List |
| Notifications | `admin-notification` | List |
| Users | `admin-user` | List |
| Settings | `admin-setting` | View, save |

**Why one folder per feature:** everything needed for a change is in one place, and features don't depend on each other. The split into list, create and edit folders mirrors the screens; section 6 explains why that is not ideal.

### `entities/`: database tables
- `*.entity.ts` describes one table: its columns and its links to other tables.
- `*.subscriber.ts` sets `created_at` and `updated_at` when a record is saved.

**Why shared instead of inside each feature:** tables link to each other and several features read the same table. The dashboard alone uses four.

```text
Department   1 ── many  Designation
Department   1 ── many  User
Designation  1 ── many  User
WorkSchedule 1 ── many  User
User         1 ── many  DailyAttendance
User         1 ── many  LateApplication
User         1 ── many  AppNotification
Status       1 ── many  LateApplication
LateApplication 1 ── many AppNotification
Holiday, Setting        no links
```

### `migrations/`: database history
Each file has `up()` to apply a change and `down()` to undo it. `synchronize` is off, so changing an entity does **not** change the database; you need a migration too.

To change a table: edit the entity, run `npm run migration:generate`, check the new file, then run `npm run migration:run`. Don't use `schema:sync`: it changes tables without recording it, so later migrations fail.

**Why:** every computer and server gets the same tables, and nothing changes in production by accident.

### `database/migrations/`: leftover
Holds one old migration for the `users` table. `typeorm.config.ts` only reads `src/migrations`, so this file never runs.

### `mail/`: emails
`mail.service.ts` builds and sends the verification and password reset emails.

**Why separate:** if you change the mail provider, only this folder changes.

### `common/` and `utils/`: shared code
- `common/decorators/match.decorator.ts` checks that two fields are equal, such as password and confirmation.
- `common/decorators/list-params.decorator.ts` reads `page` and `limit` for list endpoints.
- `common/dto/pagination.dto.ts` holds the paging rules every list shares.
- `common/swagger/` holds the API docs setup, the decorators that document endpoints, and the example responses.
- `common/polyfills/slow-buffer.ts` lets the login token package run on Node 25 and later.
- `utils/string-utils.service.ts` changes text format, for example to build usernames.

**Why separate:** they contain no business rules, so any feature can use them.

---

## 4. How the folders depend on each other

```text
app.module
 ├─► modules/*  ─► auth (guards, decorators), entities
 ├─► auth       ─► user, mail, common, entities
 ├─► user       ─► auth (guards, decorators), utils, entities
 ├─► mail       ─► entities
 └─► utils
```

Rules to keep:
1. Features in `modules/` don't import from each other. Today none of them do.
2. `entities`, `common` and `utils` never import from a feature.
3. Import from other folders with `@/`, for example `@/entities/user.entity`. `@/` means `src/`.

---

## 5. Adding a feature

1. Create the entity in `entities/`.
2. Create a migration in `migrations/`.
3. Create the feature folder in `modules/` with its DTOs, service, controller and module.
4. In the module, list the entity in `TypeOrmModule.forFeature([...])`. Without it, the service cannot get its repository.
5. Protect admin controllers with both the guard and the role:
   ```ts
   @UseGuards(JwtAuthGuard, RolesGuard)
   @Roles(Role.ADMIN)
   ```
6. Document it: `@ApiProtected('Admin / Name')` on the controller, and `@ApiList`, `@ApiCreate`, `@ApiUpdate` or `@ApiRemove` on each route. Add new group names to `common/swagger/setup-swagger.ts`.
7. Register the module in `app.module.ts`.
8. Try it in Swagger at `/api/docs`.

---

## 6. Is it well organized?

**Partly.** The main folders are clear and the layers are respected. The weak point is `modules/`, where one feature is spread over several folders.

### Good
- Controllers, services and DTOs are separated in every feature.
- Login is required by default, so a new route is not public by accident.
- Features don't depend on each other.

### To improve

| Today | Problem | Better |
|---|---|---|
| `admin-department`, `-create`, `-edit` | 3 modules, 3 controllers and 3 services for one table | One `departments` module |
| Feature modules listed inside `TypeOrmModule.forRootAsync({ imports })` | That list is for what the database setup needs, not for features | Put them in the main `imports` list |
| `AdminAdminDepartmentModule` | "Admin" twice in 20 class names | `DepartmentsModule` |
| `admin-application-status-create` next to `admin-status` | Two names for one feature | `statuses` |
| `dto/` in some places, `dtos/` in others | Inconsistent | `dto/` everywhere |
| `migrations/` and `database/migrations/` | Two places, one unused | `database/migrations/` only |
| 10 subscribers that set dates | `@CreateDateColumn` and `@UpdateDateColumn` already do this | Remove them |
| `MailService` and `UserService` listed again in `AuthModule` | Creates second copies | Import `MailModule` and `UserModule` only |
| `AppController`, `AppService` | Not registered, so they never run | Remove, or turn into a health check |
| `bcrypt`, `i18n`, `nestjs-i18n`, `passport-local`, `@nestjs-modules/mailer` | Installed but not used in the code | Remove |
| `lodash`, `dotenv` | Used, but missing from `package.json` | Add them |

### Proposed layout

```text
src/
├── main.ts
├── app.module.ts
├── common/               decorators, guards, shared pagination DTO, utils
├── database/
│   ├── entities/
│   └── migrations/
├── mail/
└── modules/
    ├── auth/
    ├── users/
    ├── dashboard/
    ├── departments/      one module: list, create, edit, delete
    │   ├── dto/
    │   ├── departments.controller.ts
    │   ├── departments.service.ts
    │   └── departments.module.ts
    ├── designations/
    ├── work-schedules/
    ├── holidays/
    ├── statuses/
    ├── attendances/
    ├── late-applications/
    ├── notifications/
    └── settings/
```

This turns the 21 folders in `modules/` into 10, plus `auth` and `users`; `admin-user` joins `users`. The URLs can stay exactly the same, so the website and mobile app would not need changes.

---

## 7. Bugs found while reading

Found by reading the code, not by running it.

### Fix first: security
1. **Admin routes don't check the role.** All 21 controllers in `modules/` use only `JwtAuthGuard`, so any logged-in employee can call them, including deletes. *Fix:* step 5 in section 5.
2. **Password hashes are sent to the client.** `GET /users/me`, `GET /users` and `GET /users/:id` return the whole user record, including the password hash and tokens. `GET /auth/me` removes the password but not the tokens. *Fix:* add `select: false` to those columns, then explicitly select them where the code needs them.

### Setup and accounts
3. **Migrations failed on a new database (fixed).** The old files defined columns twice. They are replaced by `1750782563134-InitialSchema.ts`, which creates all the original tables.
4. **Fixed: registration failed** because `phone` was required but never set. It is now optional.
5. **Fixed: new users couldn't log in.** Accounts are now verified straight away, except with `NODE_ENV=production`, where a verification email is sent.
6. **Email links are broken.** `FRONTEND_URL` and `APP_URL` are missing from `.env`. The reset link also leaves out the email address the API requires, and the promised 1-hour expiry is not enforced.

### Wrong results
7. **Edit pages load the wrong record.** `GET .../edit/:id` ignores the ID and returns the first record it finds.
8. **Saving settings adds a new row** instead of updating the existing one.
9. **Admins can't change a user's email** once there is more than one user. The duplicate check matches any other user, so it always reports a conflict.
10. **Lists have no total count, and most have no fixed order.** Clients can't show the number of pages, and records can move between pages. (Paging through the URL, such as `?page=2&limit=10`, now works.)
11. **Deletes are permanent** in `modules/`, although most of those tables have a `deleted_at` column for soft delete.

### Missing
12. **There are no employee endpoints.** `/user/dashboard`, `/user/attendances`, `/user/late-applications`, `/user/notifications` and `/user/apply-late` don't exist, but the mobile app calls them.
13. **Tests cover almost nothing.** The end-to-end test expects "Hello World!" from `/`, which fails because `AppController` is not registered.

### Suggested order
1. Security (1, 2)
2. Migrations and registration (3 to 6)
3. Wrong results (7 to 11)
4. Move to the proposed layout, one feature at a time
5. Employee endpoints and tests (12, 13)

---

## 8. Commands

Run these in `backend/`.

| Command | Use |
|---|---|
| `npm install` | Install packages, first time only |
| `npm run start:dev` | Run with automatic restart |
| `npm run build` | Build into `dist/` |
| `npm run start:prod` | Run the build |
| `npm run migration:run` | Apply migrations |
| `npm run migration:revert` | Undo the last migration |
| `npm run test` | Unit tests |

The API runs at `http://localhost:<PORT>/api`, using `PORT` from `.env`, and Swagger is at `/api/docs`. The README mentions port 3000 and a `.env.example` file; neither matches this project.
