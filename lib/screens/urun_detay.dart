
import 'package:flutter/material.dart';
import '../models/urun.dart';
import '../services/yerel_depolama.dart';

class UrunDetay extends StatefulWidget {
  final Urun urun;

  const UrunDetay({
    super.key,
    required this.urun,
  });

  @override
  State<UrunDetay> createState() => _UrunDetayState();
}

class _UrunDetayState extends State<UrunDetay> {
  bool sepetteMi = false;
    bool favorideMi = false;
    @override
@override
void initState() {
  super.initState();
  favoriDurumunuYukle();
  sepetDurumunuYukle();
}

Future<void> favoriDurumunuYukle() async {
  final favoriler = await YerelDepolama.listeOku('favoriler');

  setState(() {
    favorideMi = favoriler.contains(widget.urun.id);
  });
}
Future<void> sepetDurumunuYukle() async {
  final sepet = await YerelDepolama.listeOku('sepet');

  if (!mounted) return;

  setState(() {
    sepetteMi = sepet.contains(widget.urun.id);
  });
}
Future<void> favoriDegistir() async {
  final favoriler = await YerelDepolama.listeOku('favoriler');

  if (favoriler.contains(widget.urun.id)) {
    favoriler.remove(widget.urun.id);
  } else {
    favoriler.add(widget.urun.id);
  }

  await YerelDepolama.listeKaydet('favoriler', favoriler);

  setState(() {
    favorideMi = favoriler.contains(widget.urun.id);
  });
}
Future<void> sepetiDegistir() async {
  final sepet = await YerelDepolama.listeOku('sepet');

  if (sepet.contains(widget.urun.id)) {
    sepet.remove(widget.urun.id);
  } else {
    sepet.add(widget.urun.id);
  }

  await YerelDepolama.listeKaydet('sepet', sepet);

  if (!mounted) return;

  setState(() {
    sepetteMi = sepet.contains(widget.urun.id);
  });
}
  @override
  Widget build(BuildContext context) {
    final urun = widget.urun;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      appBar: AppBar(
  title: const Text('Ürün Detayı'),
  backgroundColor: const Color(0xFFB85C70),
  foregroundColor: Colors.white,
  actions: [
    IconButton(
      onPressed: favoriDegistir,
      icon: Icon(
        favorideMi ? Icons.favorite : Icons.favorite_border,
        color: Colors.white,
      ),
    ),
  ],
),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.network(
                urun.resim,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              urun.isim,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49383A),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              urun.slogan,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF806D70),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              urun.fiyat,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFB85C70),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Ürün Açıklaması',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49383A),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              urun.aciklama,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Color(0xFF49383A),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
               onPressed: sepetiDegistir,
                icon: Icon(
                  sepetteMi
                      ? Icons.remove_shopping_cart
                      : Icons.shopping_cart,
                ),
                label: Text(
                  sepetteMi ? 'Sepetten Çıkar' : 'Sepete Ekle',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: sepetteMi
                      ? Colors.green
                      : const Color(0xFFB85C70),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),

            if (sepetteMi) ...[
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Ürün sepetinize eklendi!',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
