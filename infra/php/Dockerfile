FROM dunglas/frankenphp:1.14.2-php8.6.1

ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

## install dependencies
RUN chmod +x /usr/local/bin/install-php-extensions \
    && apt-get update && apt-get upgrade -y && apt-get install -y \
      nano \
      git \
      unzip \
      supervisor \
      cron \
      sudo \
      wget \
    && install-php-extensions \
      pdo_mysql \
      intl \
      opcache \
      zip \
      sockets \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

## install REDIS (compilé depuis les sources, sans PECL)
RUN set -eux; \
    git clone --depth 1 https://github.com/phpredis/phpredis.git /tmp/phpredis; \
    cd /tmp/phpredis; \
    phpize; \
    ./configure; \
    make -j"$(nproc)"; \
    make install; \
    docker-php-ext-enable redis; \
    rm -rf /tmp/phpredis

## install composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer
ENV COMPOSER_ALLOW_SUPERUSER 1

COPY . /app/public