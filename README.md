# Gift Store – Flutter Mini Katalog Uygulaması

## Proje Hakkında

Gift Store, Flutter ve Dart kullanılarak geliştirilmiş bir mobil ürün katalog uygulamasıdır. Kullanıcılar ürünleri görüntüleyebilir, arama yapabilir, ürün detaylarını inceleyebilir, favorilerine ekleyebilir ve alışveriş sepetlerini yönetebilir.

## Kullanılan Teknolojiler

- Flutter
- Dart
- Material Design
- REST API
- JSON
- HTTP
- SharedPreferences (Yerel Veri Depolama)

## Flutter Sürümü

Flutter 3.50.3 (stable)

## Özellikler

- API üzerinden ürünleri listeleme
- Ürünleri GridView ile gösterme
- Ürün arama ve filtreleme
- Ürün detay sayfası
- Named Routes ile sayfalar arası geçiş
- Route arguments ile ürün bilgisi aktarma
- Ürünleri favorilere ekleme ve çıkarma
- Favorileri SharedPreferences ile kalıcı olarak saklama
- Sepete ürün ekleme ve çıkarma
- Sepet bilgilerini SharedPreferences ile kalıcı olarak saklama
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
    yerel_depolama.dart

assets/
  images/
    banner.png

screenshots/
```

## Veri Kaynağı

Ürünler WantAPI üzerinden alınmaktadır:

https://wantapi.com/products.php

Uygulama HTTP GET isteği ile API'ye bağlanır ve gelen JSON verilerini kullanarak ürünleri listeler.

## Yerel Veri Depolama

Uygulamada SharedPreferences paketi kullanılarak yerel veri depolama işlemleri gerçekleştirilmiştir.

- Favorilere eklenen ürünlerin ID bilgileri kaydedilir.
- Sepete eklenen ürünlerin ID bilgileri kaydedilir.
- Uygulama kapatılıp yeniden açıldığında kayıtlı bilgiler korunur.

## Kurulum ve Çalıştırma

Projeyi bilgisayarınıza indirdikten sonra terminalde aşağıdaki komutları çalıştırabilirsiniz:

```bash
flutter pub get
flutter run
```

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
