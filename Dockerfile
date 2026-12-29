# syntax=docker/dockerfile:1

ARG PHP_VERSION=8.6
FROM php:${PHP_VERSION}-cli

# libonig-dev is needed to build mbstring, librabbitmq-dev to build amqp.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip libonig-dev librabbitmq-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# mbstring is not included in the official PHP 8.6 image.
RUN php -m | grep -q '^mbstring$' || docker-php-ext-install mbstring

# pcntl lets the Messenger worker stop gracefully.
RUN docker-php-ext-install pcntl

# PIE is the official PHP extension installer.
RUN --mount=type=bind,from=ghcr.io/php/pie:bin,source=/pie,target=/usr/local/bin/pie \
    pie install --no-cache php-amqp/php-amqp

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

# Development image only: Composer runs as root in the container.
ENV COMPOSER_ALLOW_SUPERUSER=1

WORKDIR /app
