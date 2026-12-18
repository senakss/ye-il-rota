import 'package:shared_preferences/shared_preferences.dart';

class HesapServisi {
  // Kullanıcıyı kaydet
  static Future<void> hesapOlustur(String ad, String soyad, String eposta) async {
    final tercih = await SharedPreferences.getInstance();
    await tercih.setString('ad', ad);
    await tercih.setString('soyad', soyad);
    await tercih.setString('eposta', eposta);
    await tercih.setBool('isLoggedIn', true);
  }

  // Kullanıcı bilgilerini getir
  static Future<Map<String, String>> kullaniciGetir() async {
    final tercih = await SharedPreferences.getInstance();
    return {
      'ad': tercih.getString('ad') ?? '',
      'soyad': tercih.getString('soyad') ?? '',
      'eposta': tercih.getString('eposta') ?? '',
    };
  }

  // Çıkış yap
  static Future<void> cikisYap() async {
    final tercih = await SharedPreferences.getInstance();
    await tercih.clear(); // Tüm verileri siler
  }
}