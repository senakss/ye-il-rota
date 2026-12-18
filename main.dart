import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'giris_sayfasi.dart';
import 'ana_sayfa.dart';
import 'harita_sayfasi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final tercih = await SharedPreferences.getInstance();
  final bool girisYapildi = tercih.getBool('isLoggedIn') ?? false;
  final String kullaniciAdi = tercih.getString('ad') ?? '';

  runApp(YesilRotaApp(
    baslangicSayfasi: girisYapildi 
      ? AnaIskelet(ad: kullaniciAdi) 
      : const GirisSayfasi()
  ));
}

class YesilRotaApp extends StatelessWidget {
  final Widget baslangicSayfasi;
  const YesilRotaApp({super.key, required this.baslangicSayfasi});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yeşil Rota',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: baslangicSayfasi,
    );
  }
}

class AnaIskelet extends StatefulWidget {
  final String ad;
  const AnaIskelet({super.key, required this.ad});

  @override
  State<AnaIskelet> createState() => _AnaIskeletState();
}

class _AnaIskeletState extends State<AnaIskelet> {
  int _selectedIndex = 0;
  int suDeposu = 0;

  void _suEkle(int miktar) {
    setState(() {
      suDeposu += miktar;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> sayfalar = [
      AnaSayfa(ad: widget.ad, mevcutSu: suDeposu),
      HaritaSayfasi(onPuanKazanildi: _suEkle),
      _profilSekmesi(), // Aşağıda tanımladık
    ];

    return Scaffold(
      body: sayfalar[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Ana Sayfa"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Harita"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  // Instagram Tarzı Profil Sekmesi
  Widget _profilSekmesi() {
    return Column(
      children: [
        const SizedBox(height: 80),
        const CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage("https://ui-avatars.com/api/?name=User&background=random"),
        ),
        const SizedBox(height: 15),
        Text(widget.ad, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const Text("Doğa Dostu Üye", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _statItem("Su (L)", suDeposu.toString()),
            _statItem("Puan", (suDeposu * 10).toString()),
          ],
        ),
        const Spacer(),
        ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: const Text("Çıkış Yap", style: TextStyle(color: Colors.red)),
          onTap: () async {
            final tercih = await SharedPreferences.getInstance();
            await tercih.clear();
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const GirisSayfasi()));
          },
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _statItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}