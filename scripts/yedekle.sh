#!/bin/bash
set -e

YEDEK_KLASORU="/yedekler"
TARIH=$(date +%F_%H-%M)
mkdir -p "$YEDEK_KLASORU"


mysqldump -u moodleuser moodle | gzip > "$YEDEK_KLASORU/moodle_mariadb_yedegi_$TARIH.sql.gz"

tar -czf "$YEDEK_KLASORU/moodle_kod_yedegi_$TARIH.tar.gz" -C /var/www/html moodle

tar -czf "$YEDEK_KLASORU/moodledata_yedegi_$TARIH.tar.gz" -C /var moodledata

find "$YEDEK_KLASORU" -type f -mtime +2 -delete
