import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

/// File ini mendemonstrasikan Local Storage: Key-Value (Sesi 8).
/// Biasanya digunakan untuk menyimpan token, status login, atau tema (ringan).

class PrefsService {
  // Fungsi untuk menyimpan status login (Write)
  Future<void> saveLoginStatus(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsLoggedIn, isLoggedIn);
  }

  // Fungsi untuk membaca status login (Read)
  Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Menggunakan `?? false` sebagai default jika belum pernah login
    return prefs.getBool(AppConstants.keyIsLoggedIn) ?? false;
  }
  
  // Fungsi untuk menghapus data (Clear)
  Future<void> clearLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.keyIsLoggedIn);
  }
}
