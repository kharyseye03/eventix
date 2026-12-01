/// Tous les textes de l'app.
abstract final class AppStrings {
  static const String appName = 'Eventix';

  // Onboarding
  static const String onboardingEyebrow = "L'ÉMOTION, EN VRAI.";
  static const String onboardingTitle =
      'Le monde de vos événements à portée de main.';
  static const String onboardingSubtitle =
      'Concerts, festivals, spectacles.\nVotre prochaine vibration commence ici.';
  static const String onboardingCta = 'Commencer';

  // Connexion par téléphone
  static const String phoneEyebrow = 'CONNEXION PAR TÉLÉPHONE';
  static const String phoneTitle = 'Réservez. Retrouvez-vous. Vibrez.';
  static const String phoneSubtitle =
      'Entrez votre numéro pour recevoir un code\net retrouver votre compte Eventix.';
  static const String phoneLabel = 'Numéro de téléphone';
  static const String phoneHint = '77 000 00 00';
  static const String senegalFlag = '🇸🇳';
  static const String senegalDialCode = '+221';
  static const String phoneCta = 'Recevoir le code';

  // Vérification SMS
  static const String otpEyebrow = 'VÉRIFICATION SMS';
  static const String otpTitle = 'Un code, et vous y êtes.';
  static String otpSentTo(String phone) =>
      'Saisissez le code à 6 chiffres envoyé au $phone';
  static const String otpNotReceived = 'Code non reçu ?';
  static String otpResendIn(String time) => 'Renvoyer dans $time';
  static const String otpResend = 'Renvoyer le code';
  static const String otpCta = 'Vérifier et me connecter';

  // Accueil
  static const String homeEyebrow = 'VOTRE PROCHAINE VIBRATION';
  // shortcut: ville fixe, à remplacer par la position de l'utilisateur ou un choix de ville
  static const String homeLocation = 'Dakar, Sénégal';
  static const String searchHint = 'Un artiste, un événement…';
  static const String notifications = 'Notifications';
  static const String filters = 'Filtres';
  static const String categoryAll = 'Tout';
  static const String categoryConcerts = 'Concerts';
  static const String categoryFestivals = 'Festivals';
  static const String categoryShows = 'Spectacles';
  static const String categoryConcert = 'Concert';
  static const String categoryFestival = 'Festival';
  static const String categoryShow = 'Spectacle';
  static const String featuredTitle = 'À ne pas manquer';
  static const String upcomingTitle = 'Ça se passe bientôt';
  static const String seeAll = 'Tout voir';
  static const String book = 'Réserver';
  static const String addToFavorites = 'Ajouter aux favoris';
  static const String removeFromFavorites = 'Retirer des favoris';

  // Fiche événement
  static const String back = 'Retour';
  static const String eventScreenTitle = "L'événement";
  static const String eventNotFound = 'Événement introuvable';
  static const String priceFromLabel = 'À partir de';
  static const String chooseTickets = 'Choisir mes billets';
  static const String noTicketNeeded = 'Aucun billet nécessaire';

  // Onglets
  static const String tabHome = 'Accueil';
  static const String tabFavorites = 'Favoris';
  static const String tabTickets = 'Billets';
  static const String tabProfile = 'Profil';
  static const String comingSoon = 'Bientôt disponible';

  // Prix et dates
  static const String currency = 'F CFA';
  static const String freeEntry = 'Entrée gratuite';
  static String priceFrom(String price) => 'Dès $price';
  static const List<String> months = [
    'janvier', 'février', 'mars', 'avril', 'mai', 'juin', //
    'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
  ];
  static const List<String> monthsShort = [
    'JANV', 'FÉVR', 'MARS', 'AVR', 'MAI', 'JUIN', //
    'JUIL', 'AOÛT', 'SEPT', 'OCT', 'NOV', 'DÉC',
  ];
}
