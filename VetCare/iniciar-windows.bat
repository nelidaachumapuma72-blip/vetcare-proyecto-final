@echo off
chcp 65001 >nul
title VetCare
cd /d "%~dp0"
echo ============================================
echo   VetCare - Sistema de gestion veterinaria
echo ============================================
where php >nul 2>nul || (echo [ERROR] No se encontro PHP. Instala PHP 8.3 o superior ^(Laragon o XAMPP^) y agregalo al PATH. & pause & exit /b 1)
php -r "exit(version_compare(PHP_VERSION, '8.3.0', '>=') ? 0 : 1);" || (echo [ERROR] Se necesita PHP 8.3 o superior. & php -v & pause & exit /b 1)
php -r "exit(extension_loaded('pdo_sqlite') ? 0 : 1);" || (echo [ERROR] Activa la extension pdo_sqlite en php.ini ^(quita el ; de extension=pdo_sqlite^). & pause & exit /b 1)
if not exist public\storage php artisan storage:link
echo.
echo Abre en el navegador:  http://127.0.0.1:8000
echo Admin: admin@vetcare.test  /  password
echo Para detener: cierra esta ventana o presiona Ctrl+C
echo.
start "" http://127.0.0.1:8000
php artisan serve --host=127.0.0.1 --port=8000
pause
