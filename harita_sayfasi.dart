import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class _AtikNoktasi {
  final String ad;
  final String tur;
  final LatLng konum;
  final Color renk;

  const _AtikNoktasi({
    required this.ad,
    required this.tur,
    required this.konum,
    required this.renk,
  });
}

class HaritaSayfasi extends StatefulWidget {
  final Function(int) onPuanKazanildi;
  const HaritaSayfasi({super.key, required this.onPuanKazanildi});

  @override
  State<HaritaSayfasi> createState() => _HaritaSayfasiState();
}

class _HaritaSayfasiState extends State<HaritaSayfasi> {
  final MapController _mapController = MapController();

  // Başlangıç konumu (Etimesgut / Ankara)
  final LatLng _kullaniciKonumu = const LatLng(39.9465, 32.6710);

  final List<_AtikNoktasi> _noktalar = const [
    _AtikNoktasi(
      ad: "Etimesgut Plastik Toplama Noktası",
      tur: "Plastik",
      konum: LatLng(39.9518, 32.6815),
      renk: Colors.blue,
    ),
    _AtikNoktasi(
      ad: "Eryaman Cam Geri Dönüşüm Kutusu",
      tur: "Cam",
      konum: LatLng(39.9642, 32.6254),
      renk: Colors.orange,
    ),
    _AtikNoktasi(
      ad: "Elvankent Kağıt Toplama Merkezi",
      tur: "Kağıt",
      konum: LatLng(39.9390, 32.6340),
      renk: Colors.brown,
    ),
  ];

  bool yolculukBasladi = false;
  bool noktayaVarildi = false;
  String secilenAtik = "";
  _AtikNoktasi? _hedefNokta;

  void _atikSec(String tur) {
    final hedef = _noktalar.firstWhere(
      (n) => n.tur == tur,
      orElse: () => _noktalar.first,
    );

    setState(() {
      secilenAtik = tur;
      _hedefNokta = hedef;
      yolculukBasladi = true;
      noktayaVarildi = false;
    });

    final ortaNokta = LatLng(
      (_kullaniciKonumu.latitude + hedef.konum.latitude) / 2,
      (_kullaniciKonumu.longitude + hedef.konum.longitude) / 2,
    );
    _mapController.move(ortaNokta, 13.0);
  }

  List<_AtikNoktasi> get _gorunurNoktalar {
    if (!yolculukBasladi) return _noktalar;
    if (_hedefNokta == null) return const [];
    return [_hedefNokta!];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Atık Toplama Haritası"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _kullaniciKonumu,
              initialZoom: 13.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.yesil_rota',
              ),
              if (yolculukBasladi && _hedefNokta != null)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: [_kullaniciKonumu, _hedefNokta!.konum],
                      strokeWidth: 4.5,
                      color: Colors.green,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _kullaniciKonumu,
                    width: 44,
                    height: 44,
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.red,
                      size: 32,
                    ),
                  ),
                  ..._gorunurNoktalar.map(
                    (nokta) => Marker(
                      point: nokta.konum,
                      width: 48,
                      height: 48,
                      child: Tooltip(
                        message: "${nokta.ad} (${nokta.tur})",
                        child: Icon(
                          Icons.location_on,
                          color: nokta.renk,
                          size: 38,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (!yolculukBasladi) _atikSecimPaneli(),
          if (yolculukBasladi) _rotaVeOnayPaneli(),
        ],
      ),
    );
  }

  Widget _atikSecimPaneli() {
    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.black12)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Neyi Geri Dönüştüreceksin?",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _atikButonu("Plastik", Colors.blue, Icons.recycling),
                _atikButonu("Cam", Colors.orange, Icons.wine_bar),
                _atikButonu("Kağıt", Colors.brown, Icons.description),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _rotaVeOnayPaneli() {
    return Positioned(
      bottom: 30,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.black12)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              noktayaVarildi
                  ? "Hedefe Vardın! ($secilenAtik)"
                  : "${_hedefNokta?.ad ?? 'En Yakın Nokta'} rotası oluşturuldu",
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                if (!noktayaVarildi) {
                  setState(() => noktayaVarildi = true);
                } else {
                  widget.onPuanKazanildi(50);
                  _basariDialogu();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: noktayaVarildi ? Colors.blue : Colors.green,
              ),
              child: Text(
                noktayaVarildi ? "Atığımı Bıraktım" : "Noktaya Vardım",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _atikButonu(String isim, Color renk, IconData icon) {
    return GestureDetector(
      onTap: () => _atikSec(isim),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: renk.withValues(alpha: 0.12),
            child: Icon(icon, color: renk),
          ),
          const SizedBox(height: 4),
          Text(isim, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _basariDialogu() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Tebrikler!"),
        content: const Text("Atığını bıraktın ve 50L su kazandın!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                yolculukBasladi = false;
                noktayaVarildi = false;
                _hedefNokta = null;
                secilenAtik = "";
              });
              _mapController.move(_kullaniciKonumu, 13.0);
            },
            child: const Text("Tamam"),
          ),
        ],
      ),
    );
  }
}
