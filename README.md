
# Yeşil Rota

Geri dönüşüm ve çevre dostu rota takibi için hazırlanmış **Flutter mobil uygulaması**. Kullanıcı plastik, cam ve kağıt atık bırakma noktalarını haritada görüntüler, varış onayladığında puan ve sanal su kazanımı elde eder, çevre etkisini takip eder.

**BLP211 Mobil Programlama · Proje**
Sena Köse 25380101053

Uygulamanın kapsamı ve ekran akışı için [SPEC.md](SPEC.md) dosyasına bakabilirsiniz.

## Ekranlar

jpg dosyaları.

## Özellikler

- **Harita ve rota:** Ücretli harita API'si gerektirmeden `flutter_map` tabanlı harita üzerinden bırakma noktalarına yönlendirme. (Başta API ile yaptım ancak süresi dolduğu ve ücrete tabii tuttuğu için flutter'ın kendi map servisni kullandım.)
- **Atık türü seçimi:** Plastik, Cam ve Kağıt kategorilerinde seçim ve teslim akışı.
- **Ödül ve kazanım:** Varış onayında puan ve sanal su kazanımı (örneğin 50 puan / 50 L su ödülü).
- **Çevre etkisi özeti:** Toplam teslimat, puan ve tahmini CO₂ tasarrufu görünümü.
- **İşlem geçmişi:** Yapılan geri dönüşüm kayıtlarının listelenmesi.
- **Profil ve tercihler:** Kullanıcı bilgileri, tema ve uygulama ayarları.

Harita karoları için ağ erişimi gerekebilir; temel uygulama akışı ve yerel durum yönetimi Flutter tarafında çalışır.

## Çalıştırma

Gerekenler: Flutter SDK, Xcode / iOS Simulator (macOS) veya Android emülatörü / fiziksel cihaz.

flutter pub get
flutter run

 testleri çalıştırmak için:
flutter test

##Proje Yapısı

lib/
├── main.dart              Uygulamanın başlangıcı ve tema yapılandırması
├── ekranlar/              Harita (HaritaSayfasi), atık teslim, geçmiş ve profil ekranları
├── modeller/              Atık türü, nokta ve kazanım modelleri
└── servisler/             Harita yardımcıları ve yerel veri/durum yönetimi
test/                      Birim ve widget testleri

##Kullanılan paketler

flutter_map: Harici ücretli API olmadan harita katmanı ve konum işaretçileri için.
pubspec.yaml: Projede aktif kullanılan diğer paket ve varlık tanımları.
