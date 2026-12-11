import 'dart:convert';
import 'dart:io';

import '../models/urun.dart';

class UrunServisi {
  Future<List<Urun>> urunleriGetir() async {
    final client = HttpClient();

    try {
      final request = await client.getUrl(
        Uri.parse('https://wantapi.com/products.php'),
      );

      final response = await request.close();

      if (response.statusCode != 200) {
        throw Exception('Ürünler alınamadı.');
      }

      final cevap = await response.transform(utf8.decoder).join();

      final veriler = jsonDecode(cevap);
      final List<dynamic> urunListesi = veriler['data'];

      return urunListesi
          .map((urun) => Urun.fromJson(urun))
          .toList();
    } finally {
      client.close();
    }
  }
}