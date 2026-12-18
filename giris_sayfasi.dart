import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Hafıza için gerekli
import 'main.dart'; // AnaIskelet'e erişmek için gerekli

class GirisSayfasi extends StatefulWidget {
  const GirisSayfasi({super.key});

  @override
  State<GirisSayfasi> createState() => _GirisSayfasiState();
}

class _GirisSayfasiState extends State<GirisSayfasi> {
  // Kullanıcıdan bilgileri almak için kontrolcüler
  final TextEditingController _adController = TextEditingController();
  final TextEditingController _soyadController = TextEditingController();
  final TextEditingController _emailController = TextEditingController(); // Yeni: Email alanı
  String? _secilenKonum;

  final List<String> _konumlar = ['Çankaya', 'Yenimahalle', 'Kızılay', 'Keçiören', 'Etimesgut'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
          child: Column(
            children: [
              // Logo ve Başlık
              const Icon(Icons.eco_rounded, size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                "Yeşil Rota", 
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              const Text("Hesabını oluştur ve doğayı koru", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              
              // Ad Girişi
              TextField(
                controller: _adController,
                decoration: InputDecoration(
                  labelText: "Adınız",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),
              
              // Soyad Girişi
              TextField(
                controller: _soyadController,
                decoration: InputDecoration(
                  labelText: "Soyadınız",
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),

              // Email Girişi (Gerçek hesap hissi için)
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "E-posta Adresiniz",
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),
              
              // Konum Seçimi
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Bölgeniz",
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                items: _konumlar.map((k) => DropdownMenuItem(value: k, child: Text(k))).toList(),
                onChanged: (val) => setState(() => _secilenKonum = val),
              ),
              const SizedBox(height: 40),
              
              // Başlat Butonu
              ElevatedButton(
                onPressed: () async {
                  if (_adController.text.isNotEmpty && 
                      _soyadController.text.isNotEmpty &&
                      _emailController.text.isNotEmpty &&
                      _secilenKonum != null) {
                    
                    // --- HESAP KAYIT İŞLEMİ ---
                    final tercih = await SharedPreferences.getInstance();
                    await tercih.setBool('isLoggedIn', true); // Oturumu açık işaretle
                    await tercih.setString('ad', _adController.text);
                    await tercih.setString('soyad', _soyadController.text);
                    await tercih.setString('email', _emailController.text);
                    await tercih.setString('konum', _secilenKonum!);
                    
                    // Sayfaları yöneten ana yapıya geçiş yapıyoruz
                    if (mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnaIskelet(ad: _adController.text),
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Lütfen tüm alanları eksiksiz doldurun!")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text(
                  "Hesabımı Oluştur", 
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}