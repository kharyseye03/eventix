/// Espacements, arrondis et tailles communs.
abstract final class AppDimens {
  // Espacements
  static const double spaceXs = 4;
  static const double spaceS = 8;
  static const double spaceM = 16;
  static const double spaceL = 24;
  static const double spaceXl = 32;

  /// Marge horizontale des écrans.
  static const double screenPadding = 24;

  // Arrondis
  static const double radiusS = 8;
  static const double radiusM = 14;

  // Tailles
  static const double buttonHeight = 56;
  static const double fieldHeight = 56;
  static const double borderWidth = 1;
  static const double logoHeight = 32;
  static const double iconBox = 28;
  static const double iconBoxSmall = 18;
  static const double iconSize = 18;
  static const double iconSizeSmall = 12;
  static const double dividerHeight = 24;
  static const double otpBoxHeight = 56;

  /// Opacité des éléments inactifs (bouton d'un formulaire incomplet).
  static const double disabledOpacity = 0.4;

  /// Distance parcourue par les textes qui apparaissent en glissant.
  static const double slideOffset = 16;

  /// Ratio des photos d'en-tête (ob1 et ob3 : 1020×1542).
  static const double heroImageAspect = 1020 / 1542;

  // Part de la photo affichée : le bas, une foule sombre, est coupé
  // pour que le texte commence au bon endroit.
  static const double onboardingHeroFraction = 0.82;
  static const double authHeroFraction = 0.72;
}
