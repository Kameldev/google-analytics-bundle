# syntax=docker/dockerfile:1

ARG PHP_VERSION=8.6
FROM php:${PHP_VERSION}-cli

# libonig-dev sert à compiler mbstring, librabbitmq-dev à compiler amqp.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip libonig-dev librabbitmq-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# mbstring n'est pas incluse dans l'image officielle de PHP 8.6.
RUN php -m | grep -q '^mbstring$' || docker-php-ext-install mbstring

# pcntl permet au worker Messenger de s'arrêter proprement.
RUN docker-php-ext-install pcntl

# PIE est l'installateur officiel d'extensions PHP.
RUN --mount=type=bind,from=ghcr.io/php/pie:bin,source=/pie,target=/usr/local/bin/pie \
    pie install --no-cache php-amqp/php-amqp

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

# Image de développement uniquement : Composer tourne en root dans le conteneur.
ENV COMPOSER_ALLOW_SUPERUSER=1

WORKDIR /app
