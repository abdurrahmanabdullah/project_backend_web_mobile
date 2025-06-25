# time - Backend API

## Installation & Setup

1. Install dependencies

```bash
npm install
```

2. Configure environment variables (copy from .env.example)

```bash
cp .env.example .env
```

3. Run migrations

```bash
npm run migration:run
```

4. Start development server

```bash
npm run start:dev
```

API will be available at http://localhost:3000

## Database Commands

- `npm run migration:generate` - Generate new migration from schema changes
- `npm run migration:create` - Create new empty migration
- `npm run migration:run` - Run pending migrations
- `npm run migration:revert` - Revert last migration
- `npm run schema:sync` - Sync database schema (⚠️ use only in development)

## Server Commands

- `npm run start:dev` - Start development server with hot reload
- `npm run start:debug` - Start server in debug mode
- `npm run start:prod` - Start production server
- `npm run build` - Build application
- `npm run lint` - Run ESLint
- `npm run format` - Format code with Prettier

## Testing Commands

- `npm run test` - Run unit tests
- `npm run test:watch` - Run tests in watch mode
- `npm run test:cov` - Generate test coverage report
- `npm run test:e2e` - Run end-to-end tests

## Production Deployment

1. Build the application:

```bash
npm run build
```

2. Set production environment variables

3. Run migrations:

```bash
NODE_ENV=production npm run migration:run
```

4. Start the server:

```bash
npm run start:prod
```
