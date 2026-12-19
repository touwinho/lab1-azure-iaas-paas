#!/usr/bin/env bash
# Instalacja Nginx + PHP-FPM + MariaDB na VM (uruchamiane na maszynie przez SSH, sudo)
set -euo pipefail
DB_PASS=$(openssl rand -base64 18)          # haslo generowane na maszynie, nie trafia do repozytorium
apt-get update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y nginx mariadb-server php-fpm php-mysql
PHPV=$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')
mysql -e "CREATE DATABASE IF NOT EXISTS lab1; CREATE USER IF NOT EXISTS 'lab1app'@'localhost' IDENTIFIED BY '$DB_PASS'; GRANT SELECT ON lab1.* TO 'lab1app'@'localhost'; FLUSH PRIVILEGES;"
mysql lab1 < db/init.sql
# Sekrety jako zmienne srodowiskowe puli PHP-FPM (plik tylko dla roota)
cat > /etc/php/$PHPV/fpm/pool.d/zz-lab1-env.conf <<CONF
[www]
env[DB_DSN] = "mysql:host=localhost;dbname=lab1;charset=utf8mb4"
env[DB_USER] = "lab1app"
env[DB_PASS] = "$DB_PASS"
env[APP_MODEL] = "IaaS - Azure VM (Nginx + PHP-FPM + MariaDB)"
CONF
chmod 600 /etc/php/$PHPV/fpm/pool.d/zz-lab1-env.conf
sed "s/PHPV/$PHPV/" nginx/default.conf > /etc/nginx/sites-available/default
cp app/index.php /var/www/html/index.php
rm -f /var/www/html/index.nginx-debian.html
systemctl restart php$PHPV-fpm nginx
systemctl enable nginx mariadb php$PHPV-fpm
