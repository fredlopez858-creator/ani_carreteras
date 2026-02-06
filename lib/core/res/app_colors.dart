import 'package:flutter/material.dart';

class AppColors {
  // --- Colores Base del Logo ANI ---
  static const Color primaryBlue = Color(0xFF2454FF);
  static const Color primaryPurple = Color(0xFF9124BC);
  static const Color lightBlue = Color(0xFF34C8FB);

  // --- ALIAS PARA EL SISTEMA (Esto quita los errores) ---
  static const Color primary = primaryBlue; // main.dart buscará este
  static const Color background = Color(0xFFF1F4F8);
  static const Color accent = lightBlue;

  // Gradiente corporativo
  static const LinearGradient logoGradient = LinearGradient(
    colors: [primaryBlue, primaryPurple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}