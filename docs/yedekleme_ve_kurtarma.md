# Otomatik Yedekleme ve Kurtarma

- **Yedekleme (`/scripts/yedekle.sh`):** MariaDB veritabani (`.sql.gz`), Moodle kod dizini (`.tar.gz`) ve `/var/moodledata` (`.tar.gz`) arsivlerini zaman damgasiyla `/yedekler` altina alir; 2 gunden eski yedekleri siler.
- **Zamanlama (`crontab`):** Her gece `02:00` saatinde otomatik calisir ve ciktiyi `/var/log/moodle_yedek.log` dosyasina yazar.
- **Kimlik Dogrulama (`/root/.my.cnf`):** `chmod 600` izinli dosya ile veritabani baglantisini guvenli sekilde saglar.
- **Durum Kontrolu (`/scripts/durumkontrol.sh`):** `nginx`, `php8.4-fpm` ve `mariadb` servis durumlarini, disk kullanimini ve `/var/moodledata` boyutunu gosterir.
- **Kurtarma (`/scripts/geriyukle.sh`):** Secilen zaman damgasindaki yedegi onay (`evet`) sonrasi veritabanina ve `/var/www/html/moodle` ile `/var/moodledata` dizinlerine geri yukler.
