import 'package:flutter/material.dart';
import '../core/constants.dart';

/// File ini mendemonstrasikan Reusable Component (Sesi 3).
/// Alih-alih menulis kode tombol berulang kali di banyak halaman, kita membuat
/// satu widget custom yang bisa dipakai (reuse) di mana saja.

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // SizedBox digunakan untuk mengontrol dimensi komponen
    return SizedBox(
      width: double.infinity, // Melebar penuh (Responsive Constraints)
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
