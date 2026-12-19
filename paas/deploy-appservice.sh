#!/usr/bin/env bash
# Wdrozenie tej samej strony w modelu PaaS (Azure App Service, plan F1 Free), Cloud Shell
set -euo pipefail
RG=rg-zad1-tolwinski; LOC=austriaeast; APP=app-zad1-tolwinski
TAGS="projekt=uslugi-chmurowe student=tolwinski zadanie=lab1"
rm -rf /tmp/paas && mkdir -p /tmp/paas && cp app/index.php /tmp/paas/
# baza SQLite budowana z tego samego db/init.sql (plik poza katalogiem www, niedostepny z przegladarki)
python3 -c "import sqlite3;c=sqlite3.connect('/tmp/data.sqlite');c.executescript(open('db/init.sql').read());c.commit()"
az appservice plan create -g $RG -n asp-zad1-tolwinski -l $LOC --is-linux --sku F1 --tags $TAGS
az webapp create -g $RG -p asp-zad1-tolwinski -n $APP --runtime "PHP:8.3" --tags $TAGS
az webapp config appsettings set -g $RG -n $APP --settings \
  DB_DSN="sqlite:/home/data/data.sqlite" APP_MODEL="PaaS - Azure App Service F1 (PHP 8.3 + SQLite)" -o none
az webapp deploy -g $RG -n $APP --src-path /tmp/data.sqlite --type static --target-path /home/data/data.sqlite
(cd /tmp/paas && zip -q ../paas.zip index.php)
az webapp deploy -g $RG -n $APP --src-path /tmp/paas.zip --type zip
az webapp update -g $RG -n $APP --https-only true -o none   # tylko HTTPS
echo "https://$APP.azurewebsites.net"
