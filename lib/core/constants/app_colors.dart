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
  static const Color favorite = Color(0xFFF06A5B);
  static const Color badge = Color(0xFFF4F1EA);
  static const Color navBar = Color(0xFF151716);

  // Texte posé sur le jaune : le fond sombre garde le contraste
  static const Color onPrimary = background;
}
