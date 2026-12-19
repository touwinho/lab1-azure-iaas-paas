# Laboratorium 1 - modele uslug chmurowych i maszyny wirtualne (Azure)

Przedmiot: Uslugi i platformy deweloperskie dla aplikacji w chmurze. Autor: Tolwinski.

| Katalog | Zawartosc |
|---|---|
| `scripts/01-infra.sh` | Azure CLI: grupa zasobow, VNet + podsiec, NSG, publiczny IP, VM B2ats_v2 (Ubuntu 24.04, klucz SSH) |
| `scripts/02-vm-setup.sh` | Instalacja Nginx + PHP-FPM + MariaDB na VM, wdrozenie strony |
| `nginx/default.conf` | Konfiguracja serwera WWW |
| `app/index.php` | Strona odczytujaca dane z bazy (PDO, dane dostepowe ze zmiennych srodowiskowych) |
| `db/init.sql` | Schemat i dane testowe |
| `paas/deploy-appservice.sh` | Ta sama strona w modelu PaaS (Azure App Service F1) |

Sekrety (haslo do bazy) nie sa przechowywane w repozytorium: haslo jest generowane na maszynie
i przekazywane do PHP jako zmienna srodowiskowa puli PHP-FPM (plik z prawami 600).

Konwencja nazw: `<typ>-zad1-tolwinski`, tagi: `projekt=uslugi-chmurowe`, `student=tolwinski`, `zadanie=lab1`.
