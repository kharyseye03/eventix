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
  static const String seeAll = 'Voir tout';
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

  // Choix des billets
  static const String ticketsTitle = 'Vos billets';
  static const String stepTickets = 'Billets';
  static const String stepPayment = 'Paiement';
  static const String ticketsHeadline = 'À chacun son expérience.';
  static const String ticketsSubtitle =
      'Choisissez votre billet et votre quantité.';
  static const String ticketAvailable = 'Disponible';
  static String ticketsSelected(int count) =>
      '$count billet${_s(count)} sélectionné${_s(count)}';
  static String ticketsExclFees(int count) =>
      '$count billet${_s(count)} · hors frais';
  static const String continueLabel = 'Continuer';
  static const String removeTicket = 'Retirer un billet';
  static const String addTicket = 'Ajouter un billet';
  static String _s(int count) => count > 1 ? 's' : '';

  // Paiement
  static const String checkoutTitle = 'Votre réservation';
  static const String checkoutHeadline = 'Encore un pas vers le live.';
  static String ticketLine(int count, String name) => '$count × Billet $name';
  static const String serviceFee = 'Frais de service';
  static const String totalToPay = 'Total à payer';
  static const String paymentQuestion = 'Comment souhaitez-vous payer ?';
  static const String mobileMoney = 'Mobile Money';
  static const String wave = 'Wave';
  static const String paymentConfirmHint =
      'Vous confirmerez le paiement dans votre application.';
  static String pay(String price) => 'Payer $price';

  // Billet
  static const String ticketTitle = 'Votre billet';
  static const String share = 'Partager';
  static const String bookingConfirmed = 'RÉSERVATION CONFIRMÉE';
  static const String dateLabel = 'DATE';
  static const String timeLabel = 'HORAIRE';
  static String ticketCount(int count) => '$count billet${_s(count)}';
  static const String downloadTicket = 'Télécharger le billet';
  static const String bookingNotFound = 'Réservation introuvable';

  // Favoris
  static const String favoritesTitle = 'Mes favoris';
  static String favoritesSubtitle(int count) => switch (count) {
    0 => 'Aucune idée de sortie pour le moment.',
    1 => '1 idée pour vos prochaines sorties.',
    _ => '$count idées pour vos prochaines sorties.',
  };
  static const String favoritesEmpty =
      "Touchez le cœur d'un événement pour le retrouver ici.";
  static const String favoritesNoteTitle = 'Vos envies, au même endroit.';
  static const String favoritesNoteMessage =
      'Gardez vos prochaines sorties à portée de main.';
  static String withCount(String label, int count) => '$label ($count)';

  // Mes billets
  static const String myTicketsTitle = 'Mes billets';
  static const String myTicketsSubtitle = 'Vos prochains grands moments.';
  static const String upcomingTab = 'À venir';
  static const String pastTab = 'Passés';
  static const String confirmed = 'CONFIRMÉ';
  static const String viewTicket = 'Voir le billet';
  static String bookingTickets(int count, String name) =>
      '${ticketCount(count)} $name';
  static const String noUpcomingTickets =
      "Aucun billet à venir. Trouvez votre prochaine sortie sur l'accueil.";
  static const String noPastTickets = 'Aucun billet passé.';
  static const String dayJTitle = 'Le jour J, tout est prêt.';
  static const String dayJNoteTitle = 'Votre billet, toujours avec vous.';
  static const String dayJNoteMessage =
      'Retrouvez le QR code sur la page de votre billet.';

  // Profil
  static const String profileTitle = 'Mon profil';
  static const String memberIdentity = 'Identité du membre';
  static const String statFavorites = 'Favoris';
  static String statUpcoming(int count) =>
      count > 1 ? 'Billets à venir' : 'Billet à venir';
  static const String statPast = 'Sorties passées';
  static const String myAccount = 'MON COMPTE';
  static const String personalInfo = 'Informations personnelles';
  static const String paymentMethods = 'Moyens de paiement';
  static const String notificationsOn = 'Activées';
  static const String needHelp = "BESOIN D'UN COUP DE MAIN ?";
  static const String helpSupport = 'Aide et assistance';
  static const String logout = 'Se déconnecter';

  // Onglets
  static const String tabHome = 'Accueil';
  static const String tabFavorites = 'Favoris';
  static const String tabTickets = 'Billets';
  static const String tabProfile = 'Profil';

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
