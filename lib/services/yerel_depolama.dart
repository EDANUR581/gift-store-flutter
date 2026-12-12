import 'package:shared_preferences/shared_preferences.dart';

class YerelDepolama {
  // Ürün listesini hafızaya kaydetme
  static Future<void> listeKaydet(
    String anahtar,
    List<int> liste,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      anahtar,
      liste.join(','),
    );
  }
  // Hafızadaki ürün listesini okuma
static Future<List<int>> listeOku(String anahtar) async {
  final prefs = await SharedPreferences.getInstance();

  final veri = prefs.getString(anahtar);

  if (veri == null || veri.isEmpty) {
    return [];
  }

  return veri.split(',').map((id) => int.parse(id)).toList();
}
// Hafızadaki listeyi silme
static Future<void> listeSil(String anahtar) async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.remove(anahtar);
}
}