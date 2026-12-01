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
  static const double radiusXs = 4;
  static const double radiusS = 8;
  static const double radiusM = 14;
  static const double radiusL = 20;
  static const double radiusPill = 100;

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

  // Accueil
  static const double actionButton = 48;
  static const double chipHeight = 36;
  static const double featuredCardHeight = 300;
  static const double dateBadge = 48;
  static const double favoriteButton = 36;
  static const double thumbWidth = 72;
  static const double thumbHeight = 88;
  static const double favoriteThumbHeight = 104;
  static const double navPillWidth = 48;
  static const double navPillHeight = 28;

  // Fiche événement
  static const double topBarButton = 40;
  static const double infoIconBox = 22;
  // Choix des billets
  static const double summaryThumb = 56;
  static const double stepDot = 20;

  // Billet
  static const double ticketBannerHeight = 120;
  static const double ticketNotch = 20;
  static const double qrSize = 150;
  static const double dashWidth = 6;

  /// Photo de la fiche : un peu plus large que haute.
  static const double eventImageAspect = 4 / 3;

  /// Opacité des éléments inactifs (bouton d'un formulaire incomplet).
  static const double disabledOpacity = 0.4;

  /// Distance parcourue par les textes qui apparaissent en glissant.
  static const double slideOffset = 16;

  /// Hauteur minimale de la photo d'en-tête quand la place manque (clavier ouvert, petit écran).
  static const double heroMinHeight = 120;
}
