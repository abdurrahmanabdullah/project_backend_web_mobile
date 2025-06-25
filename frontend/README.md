# time - Frontend

## Installation & Setup

1. Install PHP dependencies
```bash
composer install
```

2. Install Node dependencies
```bash
npm install
```

3. Configure environment variables (copy from .env.example)
```bash
cp .env.example .env
php artisan key:generate
```

4. Run migrations and seed database
```bash
php artisan migrate --seed
```

5. Start development server
```bash
php artisan serve
npm run dev
```

Application will be available at http://localhost:8000

## Development Commands

- `php artisan test` - Run tests
- `php artisan migrate:fresh --seed` - Reset database with fresh data
- `npm run build` - Build frontend assets
- `php artisan cache:clear` - Clear application cache
- `php artisan route:cache` - Cache routes
- `php artisan config:cache` - Cache config

## Production Deployment

1. Set production environment:
```bash
composer install --optimize-autoloader --no-dev
npm install --production
```

2. Optimize Laravel:
```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

3. Build assets:
```bash
npm run build
```

4. Set production permissions:
```bash
chmod -R 755 storage bootstrap/cache
```