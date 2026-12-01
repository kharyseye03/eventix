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
    this.ticketTypes = const [],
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

  /// Billets en vente, du moins cher au plus cher. Vide = entrée gratuite.
  final List<TicketType> ticketTypes;

  /// Mis en avant dans « À ne pas manquer ».
  final bool featured;

  /// Prix du billet le moins cher en F CFA, null si l'entrée est gratuite.
  int? get priceFrom => ticketTypes.isEmpty ? null : ticketTypes.first.price;
}

class TicketType {
  const TicketType({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  final String id;
  final String name;
  final String description;

  /// En F CFA.
  final int price;
}

// shortcut: plafond fixe pour tous les événements, à remplacer par la limite renvoyée par l'API
const int maxTicketsPerOrder = 10;
