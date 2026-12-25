FROM php:8.3-cli-bookworm

RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    git \
    unzip \
    libcurl4-openssl-dev \
    libonig-dev \
    libsqlite3-dev \
    libxml2-dev \
    libzip-dev \
    && update-ca-certificates \
    && rm -rf /var/lib/apt/lists/*


RUN set -eux; \
    for extension in curl mbstring pdo_sqlite sqlite3 xml bcmath zip; do \
        if ! php -m | grep -qi "^${extension}$"; then \
            docker-php-ext-install -j"$(nproc)" "$extension"; \
        fi; \
    done


RUN echo "curl.cainfo=/etc/ssl/certs/ca-certificates.crt" \
    > /usr/local/etc/php/conf.d/cacert.ini \
    && echo "openssl.cafile=/etc/ssl/certs/ca-certificates.crt" \
    >> /usr/local/etc/php/conf.d/cacert.ini

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["entrypoint.sh"]
