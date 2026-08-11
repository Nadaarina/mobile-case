import 'package:flutter/material.dart';

/// File ini mendemonstrasikan penyimpanan konstanta global (Sesi 1 & 3).
/// Semua nilai yang statis dan sering digunakan berulang sebaiknya disimpan di sini.

class AppColors {
  // Penggunaan `static const` sangat direkomendasikan di Dart untuk konstanta
  // karena nilainya dihitung pada saat compile-time (performa lebih baik).
  static const Color primary = Color(0xFF6200EE);
  static const Color primaryVariant = Color(0xFF3700B3);
  static const Color secondary = Color(0xFF03DAC6);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFB00020);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF757575);
}

class AppConstants {
  // Base URL untuk koneksi ke backend Express lokal.
  // Catatan: 10.0.2.2 adalah IP khusus di Android Emulator untuk mengakses localhost (127.0.0.1) mesin host.
  // Jika menggunakan iOS Simulator atau Web, ganti menjadi 'http://localhost:5001'.
  static const String baseUrl = 'http://localhost:5001';
  
  // Key untuk local storage (Sesi 8)
  static const String keyIsLoggedIn = 'IS_LOGGED_IN';
}
