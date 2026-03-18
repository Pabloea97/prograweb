FROM php:8.2

WORKDIR /app

COPY . .

# 🔧 Instalar dependencias necesarias para SQLite
RUN apt-get update && apt-get install -y \
    unzip \
    git \
    libsqlite3-dev

# 🔧 Instalar extensiones PHP
RUN docker-php-ext-install pdo pdo_sqlite

# Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN composer install

# 🔥 Permisos Laravel
RUN chmod -R 775 storage bootstrap/cache

# 🔥 Crear DB por si acaso
RUN touch database/database.sqlite

CMD php artisan serve --host=0.0.0.0 --port=$PORT