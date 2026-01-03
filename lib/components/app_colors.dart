import 'package:flutter/material.dart';

class AppColors {
  static const primaryBlue = Color(0xFF3341C9); // Azul escuro do card
  static LinearGradient background = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFD3D6FF)],
  ); // Fundo da tela
  static const inputLabel = Colors.white;
  static const warningBg = Color(0xFFFFF8E1); // Fundo do aviso amarelo
  static const warningBorder = Color(0xFFFFD54F);
}
