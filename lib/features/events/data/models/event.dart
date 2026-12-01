import '../../../../core/constants/constants.dart';

enum EventCategory {
  concert(AppStrings.categoryConcerts, AppStrings.categoryConcert),
  festival(AppStrings.categoryFestivals, AppStrings.categoryFestival),
  show(AppStrings.categoryShows, AppStrings.categoryShow);

  const EventCategory(this.label, this.singular);

  /// Pluriel, pour les filtres (« Festivals »).
  final String label;

  /// Singulier, sur une carte (« Festival »).
  final String singular;
}

class Event {
  const Event({
    required this.id,
    required this.title,
    required this.category,
    required this.genre,
    required this.venue,
    required this.city,
    required this.date,
    required this.image,
    required this.tagline,
    required this.description,
    this.priceFrom,
    this.featured = false,
  });

  final String id;
  final String title;
  final EventCategory category;

  /// Style précis affiché à côté de la catégorie (« Électro », « Jazz »…).
  final String genre;
  final String venue;
  final String city;
  final DateTime date;

  /// Chemin de l'image (AppAssets).
  final String image;

  /// Accroche de la fiche (« Le live, sans retenue. »).
  final String tagline;
  final String description;

  /// Prix du billet le moins cher en F CFA, null si l'entrée est gratuite.
  final int? priceFrom;

  /// Mis en avant dans « À ne pas manquer ».
  final bool featured;
}
