import 'package:flutter/material.dart';

class ProfilSayfasi extends StatelessWidget {
  const ProfilSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profilim"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          // Profil Resmi ve İsim
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 15),
          const Text("Sena Köse", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("sena@yesilrota.com", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 30),
          
          // İstatistik Kartları
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _profilBilgiKarti("Seviye", "Doğa Dostu", Icons.workspace_premium),
                const SizedBox(width: 10),
                _profilBilgiKarti("Puan", "150", Icons.star),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          // Ayarlar Listesi
          const Divider(),
          _profilMenuElemani(Icons.eco, "Geri Dönüşüm Geçmişim"),
          _profilMenuElemani(Icons.settings, "Ayarlar"),
          _profilMenuElemani(Icons.help_outline, "Yardım ve Destek"),
        ],
      ),
    );
  }

  Widget _profilBilgiKarti(String baslik, String deger, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.green),
            const SizedBox(height: 5),
            Text(baslik, style: const TextStyle(fontSize: 12)),
            Text(deger, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _profilMenuElemani(IconData icon, String metin) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(metin),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}