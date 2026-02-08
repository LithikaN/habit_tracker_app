import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0D0D0D); 
  static const Color cardBG = Color(0xFF1A1A1A);    
  static const Color primary = Color(0xFF8B5CF6);   // Electric Violet
  static const Color accent = Color(0xFF10B981);    // Emerald Green
  static const Color danger = Color(0xFFEF4444);    
  static const Color textMain = Colors.white;
  static const Color textDim = Colors.white60;
}

class AppDecorations {
  static BoxDecoration glassCard = BoxDecoration(
    color: AppColors.cardBG,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: Colors.white.withOpacity(0.05)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.5),
        blurRadius: 20,
        offset: const Offset(0, 10),
      )
    ],
  );

  static InputDecoration textFieldStyle(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: AppColors.textDim, fontSize: 14),
      prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.white10, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    );
  }
}