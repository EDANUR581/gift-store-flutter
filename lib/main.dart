import 'package:flutter/material.dart';
import 'services/urun_servisi.dart';
import 'screens/urun_detay.dart';
import 'models/urun.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const AnaSayfa(),
        '/detay': (context) {
          final urun =
              ModalRoute.of(context)!.settings.arguments as Urun;
          return UrunDetay(urun: urun);
        },
      },
      debugShowCheckedModeBanner: false,
      title: 'Gift Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB85C70),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB85C70),
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  final UrunServisi servis = UrunServisi();
  String aramaKelimesi = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gift Store'),
      ),
      body: FutureBuilder(
        future: servis.urunleriGetir(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Ürünler yüklenirken hata oluştu.'),
            );
          }

          final tumUrunler = snapshot.data!;

          final urunler = tumUrunler.where((urun) {
            return urun.isim
                .toLowerCase()
                .contains(aramaKelimesi.toLowerCase());
          }).toList();

          return SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/banner.png',
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    cursorColor: const Color(0xFFB85C70),
                    style: const TextStyle(
                      color: Color(0xFF49383A),
                    ),
                    decoration: InputDecoration(
                      hintText: 'Ürün ara...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFFF3DDE1),
                        ),
                      ),
                    ),
                    onChanged: (deger) {
                      setState(() {
                        aramaKelimesi = deger;
                      });
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Ürünlerimiz',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF49383A),
                    ),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(10),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: urunler.length,
                  itemBuilder: (context, index) {
                    final urun = urunler[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/detay',
                          arguments: urun,
                        );
                      },
                      child: Card(
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.network(
                                urun.resim,
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ),
                            ),
                            ListTile(
                              title: Text(
                                urun.isim,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text(
                                urun.fiyat,
                                style: const TextStyle(
                                  color: Color(0xFFB85C70),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}