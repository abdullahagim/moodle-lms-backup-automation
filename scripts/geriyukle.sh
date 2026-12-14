sudo tee /scripts/geri_yukle.sh > /dev/null <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

YEDEK_KLASORU="/yedekler"
DB_ADI="moodle"
KOD_HEDEF="/var/www/html/moodle"
DATA_HEDEF="/var/moodledata"

if [ "$#" -ne 1 ]; then
    echo "Kullanim: sudo /scripts/geri_yukle.sh <ZAMAN_DAMGASI>"
    echo "Ornek : sudo /scripts/geri_yukle.sh 2026-12-13_22-23"
    echo ""
    echo "Mevcut yedekler:"
    ls -lh "$YEDEK_KLASORU"
    exit 1
fi

DAMGA="$1"
SQL_DOSYASI="$YEDEK_KLASORU/moodle_mariadb_yedegi_${DAMGA}.sql.gz"
KOD_DOSYASI="$YEDEK_KLASORU/moodle_kod_yedegi_${DAMGA}.tar.gz"
DATA_DOSYASI="$YEDEK_KLASORU/moodledata_yedegi_${DAMGA}.tar.gz"

for f in "$SQL_DOSYASI" "$KOD_DOSYASI" "$DATA_DOSYASI"; do
    if [ ! -f "$f" ]; then
        echo "HATA: Eksik yedek dosyasi -> $f"
        exit 1
    fi
    gzip -t "$f"
done

echo "DIKKAT: '$DAMGA' zaman damgali yedek geri yuklenecek."
echo "Canli veritabani ($DB_ADI), $KOD_HEDEF ve $DATA_HEDEF uzerine yazilacak!"
read -r -p "Devam etmek istiyor musunuz? (evet yazin): " ONAY
if [ "$ONAY" != "evet" ]; then
    echo "Islem iptal edildi."
    exit 0
fi

# Bakim modunu ac (Moodle varsa)
if [ -f "$KOD_HEDEF/admin/cli/maintenance.php" ]; then
    php "$KOD_HEDEF/admin/cli/maintenance.php" --enable || true
fi

# 1. Veritabani geri yukleme (MariaDB)
mariadb -e "DROP DATABASE IF EXISTS \`$DB_ADI\`; CREATE DATABASE \`$DB_ADI\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
gunzip -c "$SQL_DOSYASI" | mariadb "$DB_ADI"

# 2. Moodle kod klasoru geri yukleme
rm -rf "$KOD_HEDEF"
mkdir -p "$KOD_HEDEF"
tar -xzf "$KOD_DOSYASI" -C /

# 3. Moodledata klasoru geri yukleme
rm -rf "$DATA_HEDEF"
mkdir -p "$DATA_HEDEF"
tar -xzf "$DATA_DOSYASI" -C /

# Yetkileri duzenle ve bakim modunu kapat
chown -R www-data:www-data "$KOD_HEDEF" "$DATA_HEDEF" || true
if [ -f "$KOD_HEDEF/admin/cli/maintenance.php" ]; then
    php "$KOD_HEDEF/admin/cli/maintenance.php" --disable || true
fi

echo "Geri yukleme tamamlandi ($DAMGA)."
EOF
sudo chmod +x /scripts/geri_yukle.sh
