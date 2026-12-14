# Moodle Örnek Ders Ortamı ve Otomatik Yedekleme / Kurtarma Sistemi

Linux sunucu üzerinde Moodle LMS kurulumu, rol tabanlı örnek ders ortamı (materyal, ödev, kısa sınav, notlandırma) ve Bash + MariaDB + Cron tabanlı otomatik yedekleme ile otomatik geri yükleme ve sistem kurtarma altyapısını içeren sistem yönetimi projesidir.

## Proje Yapısı
- scripts/: yedekle.sh , geriyukle.sh ve durumkontrol.sh betikleri
- config/: Örnek crontab zamanlama satırı ve parolasız .my.cnf şablonu
- docs/: Proje raporu, Prezi sunum PDF kopyası, iş ilanı incelemeleri ve bireysel katkı beyanları
- assets/: Kurulum, ders ortamı ve test doğrulama ekran görüntüleri

## Kullanım
    # Sistem servisleri, disk alanı ve moodledata boyutunu kontrol etme
    sudo /scripts/durumkontrol.sh
    
    # Manuel yedek alma
    sudo /scripts/yedekle.sh

    # Mevcut yedekleri listeleme ve zaman damgalı geri yükleme
    sudo ls -lh /yedekler
    sudo /scripts/geriyukle.sh 2026-12-13_22-23

## Güvenlik Notu
Bu depoda sunucu parolaları, veritabanı kimlik bilgileri veya gerçek kişilere ait hassas veriler yer almamaktadır.
