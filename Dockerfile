FROM php:8.2

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y unzip git
RUN docker-php-ext-install pdo pdo_sqlite

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN composer install

# 🔥 ESTA ES LA PARTE IMPORTANTE
RUN chmod -R 775 storage bootstrap/cache

CMD php artisan serve --host=0.0.0.0 --port=$PORT