# Set the values of .env.example as environment variables when starting the container.
# Run "php artisan migrate --seed --force" in it once per release.
FROM composer:2 AS vendor
WORKDIR /app
COPY . .
RUN composer install --no-dev --no-interaction --ignore-platform-reqs --optimize-autoloader

FROM php:8.4-apache
RUN docker-php-ext-install pdo_mysql && a2enmod rewrite \
    && sed -i 's#/var/www/html#/var/www/html/public#' /etc/apache2/sites-available/000-default.conf \
    && sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf
COPY --from=vendor --chown=www-data:www-data /app /var/www/html
EXPOSE 80
