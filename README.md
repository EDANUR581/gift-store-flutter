
# Gift Store – Flutter Mini Katalog Uygulaması

## Proje Hakkında
Gift Store, Flutter ve Dart kullanılarak geliştirilmiş bir mobil ürün katalog uygulamasıdır. Kullanıcılar ürünleri görüntüleyebilir, arama yapabilir ve ürün detaylarını inceleyebilir.

## Kullanılan Teknolojiler
- Flutter
- Dart
- Material Design
- REST API
- JSON

## Flutter Sürümü
Flutter 3.50.3 (stable)

## Özellikler
- API üzerinden ürünleri listeleme
- Ürünleri GridView ile gösterme
- Ürün arama ve filtreleme
- Ürün detay sayfası
- Named Routes ile sayfalar arası geçiş
- Route arguments ile ürün bilgisi aktarma
- Sepete ekleme ve çıkarma simülasyonu
- Pembe ve krem renk teması

## Proje Klasör Yapısı

```text
lib/
  main.dart
  models/
    urun.dart
  screens/
    urun_detay.dart
  services/
    urun_servisi.dart

assets/
  images/
    banner.png
```

## Veri Kaynağı
Ürünler WantAPI üzerinden alınmaktadır:
https://wantapi.com/products.php

## Kurulum ve Çalıştırma

Projeyi bilgisayarınıza indirdikten sonra terminalde:

```bash
flutter pub get
flutter run
```

komutlarını çalıştırabilirsiniz.

## Geliştirici
Edanur Öztürk

## Proje Türü
Flutter Mobil Uygulama – Mini Katalog

## Ekran Görüntüleri

### Ana Sayfa
![Ana Sayfa](screenshots/gift-store-ana-sayfa.png.png)

### Ürün Arama
![Ürün Arama](screenshots/gift-store-arama.png.png)

### Ürün Arama 2
![Ürün Arama 2](screenshots/gift-store-arama2.png.png)

### Ürün Detay
![Ürün Detay](screenshots/gift-store-detay.png.png)