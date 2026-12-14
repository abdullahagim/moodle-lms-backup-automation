#!/bin/bash

TARIH=$(date '+%Y-%m-%d %H:%M:%S')
echo "Tarih: $TARIH"

echo "==== Sistem Durumu ===="
echo "nginx: $(systemctl is-active nginx)"
echo "php8.4-fpm: $(systemctl is-active php8.4-fpm)"
echo "mariadb: $(systemctl is-active mariadb)"

echo "==== Disk Alanı ===="
df -h /

echo "==== Moodledata Boyutu ===="
sudo du -sh /var/moodledata
