import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'views/main_navigation.dart';

/// Entry Point Aplikasi (Sesi 1)
void main() {
  runApp(const MobileCaseApp());
}

/// Root dari Aplikasi Flutter (Sesi 1 & 4)
class MobileCaseApp extends StatelessWidget {
  const MobileCaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edu Flutter App',
      // Menggunakan tema terpusat (Sesi 3)
      theme: AppTheme.lightTheme,
      
      // Menonaktifkan banner debug di pojok kanan atas
      debugShowCheckedModeBanner: false,

      // Konfigurasi Routing (Sesi 4)
      // initialRoute adalah halaman pertama yang dibuka
      initialRoute: '/',
      
      // routes adalah kumpulan "Named Routes" yang terdaftar
      routes: {
        '/': (context) => const MainNavigation(), // Rute '/' mengarah ke Navigasi Bawah
        // Catatan: DetailView tidak bisa dipanggil lewat string map sederhana jika
        // membutuhkan passing argument kompleks lewat constructor.
        // DetailView didemonstrasikan menggunakan MaterialPageRoute (push) pada HomeView.
      },
    );
  }
}
