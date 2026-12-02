import 'package:flutter/material.dart';

/// Toutes les couleurs de l'app (issues de la maquette Figma).
abstract final class AppColors {
  // Couleurs de marque
  static const Color background = Color(0xFF0B0D0C);
  static const Color primary = Color(0xFFF5C431);

  // shortcut: valeurs relevées à l'œil sur la maquette, à remplacer par les valeurs exactes du Figma
  static const Color surface = Color(0xFF1C1E1D);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB3B5B4);
  static const Color accent = Color(0xFFF39A1E);
  static const Color divider = Color(0xFF3A3C3B);
  static const Color cardBorder = Color(0x40FFFFFF);
  static const Color favorite = Color(0xFFF06A5B);
  static const Color badge = Color(0xFFF4F1EA);
  static const Color navBar = Color(0xFF151716);
  static const Color selectedSurface = Color(0xFF26231A);
  static const Color success = Color(0xFF2FB774);
  static const Color successSurface = Color(0xFF12301F);
  static const Color secure = Color(0xFF7B5CF0);
  static const Color share = Color(0xFF2F80ED);
  static const Color ticketPaper = Color(0xFFFFFFFF);
  static const Color ticketMuted = Color(0xFF6B6E6C);

  // Texte posé sur le jaune : le fond sombre garde le contraste
  static const Color onPrimary = background;
}
