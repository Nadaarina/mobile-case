import 'package:flutter/material.dart';
import 'user_model.dart';

void main() {
  // Simulasi JSON dari API
  final Map<String, dynamic> jsonResponse = {
    'name': 'Budi Santoso',
    'age': 22,
    // 'id', 'email', dan 'isActive'
  };

  // Konversi JSON ke Objek
  final UserModel user = UserModel.fromJson(jsonResponse);

  print('Nama: ${user.name}');
  print('ID: ${user.id}');
  print('Status: ${user.isActive}');

  // Konversi kembali Objek ke JSON
  print('To JSON: ${user.toJson()}');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tugas 2 - User Model'),
        ),
        body: Center(
          child: Text(
            'Nama: Budi Santoso\n'
            'ID: \n'
            'Status: false',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}