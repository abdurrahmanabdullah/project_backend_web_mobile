# time - Frontend

Next.js web app for attendance and late applications. It gets all its data from the NestJS API in `../backend`.

## Setup

Needs Node.js 24.15 or later.

```bash
npm install
cp .env.example .env   # set API_URL to the backend, including /api
npm run dev            # http://localhost:8000
```

| Command | What it does |
| --- | --- |
| `npm run dev` | Development server |
| `npm run build` / `npm start` | Production build / run it |
| `npm test` | Unit tests |
| `npm run lint` / `npm run typecheck` | Code checks |

In production the session cookie is `Secure`, so serve the app over HTTPS (`localhost` also works).

## Structure

```
src/
  proxy.ts           Sends visitors without a session to /login
  app/               Routes only; each page is a few lines
  features/
    resources/       List, search, create, edit and delete for every module
    auth/ dashboard/ late-application/ profile/ settings/
  components/
    ui/              ActionForm, DataTable, Button, Badge, Notice...
    layout/          Sidebar, top bar, theme toggle
  lib/
    api.ts           The only file that calls the backend
    session.ts       Login cookie, getCurrentUser, requireRole
    forms.ts         Field definitions and validation
```

Rules that keep it simple and safe:

- The browser never calls the API or sees the token. Pages and server actions do, through `authApi`.
- Every protected page and action calls `requireRole`.
- Forms are a list of `Field`s, shown by `ActionForm` and checked by `parseForm`.

## Add a module

1. Add its type to `src/lib/types.ts`.
2. Add a `defineResource({...})` to `src/features/resources/admin.tsx` (columns, search text, form fields, `canDelete`) and to the list at the end of that file.
3. Add a link in `src/components/layout/nav-items.ts`.

The list, search, paging, create, edit and delete pages then exist at `/admin/<slug>`.

## Backend behaviour this app works around

- List endpoints read `page` and `limit` from the body of a GET request, so `lib/api.ts` uses `node:http`; `fetch` cannot do that.
- `GET /admin/<module>/edit/:id` ignores the id and returns the first record, so edit pages look the record up in the list.
- Lists have no search and no total. Search scans up to 2,000 records, and paging is previous/next.
- `/user/dashboard`, `/user/attendances`, `/user/late-applications`, `/user/notifications` and `/user/apply-late` do not exist yet. Those pages say so and start working once the endpoints are added.
