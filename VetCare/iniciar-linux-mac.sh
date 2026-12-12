#!/usr/bin/env bash
# VetCare - inicio rápido (Linux / macOS)
cd "$(dirname "$0")"
command -v php >/dev/null || { echo "No se encontró PHP 8.3+"; exit 1; }
php -r "exit(version_compare(PHP_VERSION, '8.3.0', '>=') ? 0 : 1);" || { echo "Se necesita PHP 8.3 o superior"; exit 1; }
[ -e public/storage ] || php artisan storage:link
echo "Abre http://127.0.0.1:8000  (admin@vetcare.test / password)"
php artisan serve --host=127.0.0.1 --port=8000
