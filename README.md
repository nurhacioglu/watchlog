# WatchLog

Aşama 1 arayüz prototipi: Film ve dizi keşfi, arama/filtreleme, detay görüntüleme,
izleme listesi ve profil ekranlarını modüler Flutter yapısında sunar.

## Ekranlar ve Mimari
- `lib/models/media_item.dart`: İçerik veri modeli
- `lib/data/sample_media.dart`: Örnek veri listesi (API/DB yok)
- `lib/widgets/media_card.dart`: Ortak kart bileşeni
- `lib/screens/`: `home_screen.dart`, `search_screen.dart`, `detail_screen.dart`, `watchlist_screen.dart`, `profile_screen.dart`
- `lib/main.dart`: Alt gezinme (`NavigationBar`) ve ortak izleme listesi durumu

## Kurulum ve Çalıştırma
```bash
flutter pub get
flutter run -d chrome
## Grup Bilgileri
- Grup Adı: WatchLog Ekibi
- Üyeler: Nur Hacıoğlu (Bilişim Sistemleri ve Teknolojileri)