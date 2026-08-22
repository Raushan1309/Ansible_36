#!/bin/bash

HOUR=$(date +%H)

if [ $((10#$HOUR / 2 % 2)) -eq 0 ]; then
    cp /var/www/tanya.html /var/www/html/index.html
else
    cp /var/www/heena.html /var/www/html/index.html
fi

systemctl reload apache2
