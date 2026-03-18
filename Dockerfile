FROM php:8.2

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y unzip git
RUN docker-php-ext-install pdo pdo_mysql

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN composer install

CMD php artisan serve --host=0.0.0.0 --port=$PORT