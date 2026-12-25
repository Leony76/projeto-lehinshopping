#!/bin/sh

set -e

cd /var/www/html

if [ ! -f .env ]; then
    cp .env.example .env
fi

if [ ! -f vendor/autoload.php ]; then
    composer install --no-interaction --prefer-dist
fi

mkdir -p database
touch database/database.sqlite

if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --force
fi

php artisan optimize:clear

php artisan migrate --force

php artisan db:seed --force

exec php artisan serve --host=0.0.0.0 --port=8000