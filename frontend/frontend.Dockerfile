# frontend.Dockerfile (Laravel)
FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    git curl libpng-dev libonig-dev libxml2-dev \
    zip unzip nodejs npm libpq-dev postgresql-server-dev-all \
    && rm -rf /var/lib/apt/lists/*

# Install PHP extensions first
RUN docker-php-ext-install \
    pdo pdo_mysql pdo_pgsql pgsql \
    mbstring exif pcntl bcmath gd

# Copy your Laravel app
WORKDIR /var/www/html
COPY . /var/www/html

# Make Apache serve /var/www/html/public
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

# Update the default Apache config to match the new doc root
RUN sed -ri -e 's!/var/www/html!/var/www/html/public!g' /etc/apache2/sites-available/000-default.conf

# (Optional) Enable mod_rewrite for Laravel .htaccess
RUN a2enmod rewrite

# Install Composer & Node
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/bin --filename=composer
RUN composer install --no-dev --optimize-autoloader
RUN npm install && npm run build

# Run laravel optimization
RUN php artisan config:cache \
    && php artisan route:cache \
    && php artisan view:cache

# Fix permissions
RUN chown -R www-data:www-data storage bootstrap/cache

EXPOSE 80

CMD ["apache2-foreground"]