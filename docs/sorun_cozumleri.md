# Karsilasilan Sorunlar ve Cozumler

1. **Moodle 5.3.2 Kok Dizin Yapisi:** Nginx `root` yolunun `/var/www/html/moodle/public` olacak sekilde ayarlanmasi ve `www-data` dizin izinlerinin dogrulanmasiyla cozumlendi.
2. **ngrok Tuneli ve Dis Erisim:** Windows uzerinden acilan `ngrok` HTTP tuneli ve Moodle site/URL ayarlarinin uyumlu calistirilmasiyla saglandi.
3. **`mysqldump` 1045 Erisim Hatasi:** `/root/.my.cnf` (`chmod 600`) dosyasinin olusturulmasi ve betiklerde `--defaults-extra-file=/root/.my.cnf` kullanilmasiyla giderildi.
4. **`geriyukle.sh` Dizin ve Servis Uyumsuzlugu:** Arsivlerin yanlis hedefe (`-C /`) acilmasi ve servis durdurma/baslatma eksikligi duzeltilerek `/var/www/html/moodle` ve `/var/moodledata` hedeflerine hizalandi.
