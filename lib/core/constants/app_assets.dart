/// Chemins des images.
abstract final class AppAssets {
  static const String _images = 'assets/images';

  /// Logo blanc et doré sur fond transparent.
  static const String logo = '$_images/Logo.png';

  /// Photo de concert haute avec le ticket intégré (onboarding), coupée sous le ticket.
  static const String onboardingHero = '$_images/ob1_tall.jpg';

  /// Même photo haute sans ticket (connexion et code SMS).
  static const String authHero = '$_images/ob3_tall.jpg';

  // shortcut: photos libres de droits pour les événements fictifs,
  // à remplacer par les images envoyées par l'API
  static const String eventElectro = '$_images/event_electro.jpg';
  static const String eventClub = '$_images/event_club.jpg';
  static const String eventJazz = '$_images/event_jazz.jpg';
  static const String eventPercussions = '$_images/event_percussions.jpg';
  static const String eventComedy = '$_images/event_comedy.jpg';
  static const String eventFestival = '$_images/event_festival.jpg';
}
