import 'package:flutter/material.dart';

class AnaSayfa extends StatefulWidget {
  final String ad;
  final int mevcutSu;

  const AnaSayfa({super.key, required this.ad, required this.mevcutSu});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  int agacBuyumePuani = 0;

  Widget _agacDurumu() {
    if (agacBuyumePuani < 50) return const Text("🌱", style: TextStyle(fontSize: 120));
    if (agacBuyumePuani < 150) return const Text("🌿", style: TextStyle(fontSize: 120));
    return const Text("🌳", style: TextStyle(fontSize: 120));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Text("Merhaba, ${widget.ad}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.green.shade100, width: 2),
              ),
              child: Column(
                children: [
                  _agacDurumu(),
                  const SizedBox(height: 20),
                  Text("Su Depon: ${widget.mevcutSu} L", style: const TextStyle(fontSize: 18, color: Colors.blue)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: widget.mevcutSu >= 10 ? () {
                      setState(() { agacBuyumePuani += 10; });
                    } : null,
                    child: const Text("Fidanı Sula (-10L)"),
                  ),
                ],
              ),
            ),
            _bilgiKarti(Icons.history, "Geri Dönüşüm Geçmişim"),
            _bilgiKarti(Icons.emoji_events, "Başarılarım"),
          ],
        ),
      ),
    );
  }

  Widget _bilgiKarti(IconData icon, String baslik) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(baslik),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}