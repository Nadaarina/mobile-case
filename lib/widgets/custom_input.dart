import 'package:flutter/material.dart';

/// File ini mendemonstrasikan Reusable Component untuk Input Form (Sesi 3 & 5).

class CustomInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;

  const CustomInput({
    Key? key,
    required this.label,
    required this.controller,
    this.validator,
    this.isPassword = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0), // Jarak antar input
      child: TextFormField(
        controller: controller, // Menghubungkan input dengan State Management lokal
        obscureText: isPassword, // Untuk password
        validator: validator, // Untuk validasi (Form)
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
      ),
    );
  }
}
