import '../../../core/constants/constants.dart';
import 'models/event.dart';

// shortcut: événements fictifs écrits en dur, à remplacer par l'appel à l'API des événements
final List<Event> eventsMock = [
  Event(
    id: 'nuit-electrique',
    title: 'Nuit électrique',
    category: EventCategory.festival,
    genre: 'Électro',
    venue: 'Monument de la Renaissance',
    city: 'Dakar',
    date: DateTime(2026, 12, 20, 21),
    image: AppAssets.eventElectro,
    tagline: 'Le live, sans retenue.',
    description:
        'Une scène, des basses et toute une nuit pour vibrer. Retrouvez '
        "l'énergie du live au pied du Monument, entre électro et moments à partager.",
    ticketTypes: _tiers(2000),
    featured: true,
  ),
  Event(
    id: 'festival-des-arts',
    title: 'Festival des Arts',
    category: EventCategory.festival,
    genre: 'Pluridisciplinaire',
    venue: 'Place du Souvenir Africain',
    city: 'Dakar',
    date: DateTime(2027, 1, 9, 17),
    image: AppAssets.eventFestival,
    tagline: 'La ville comme scène.',
    description:
        'Musique, danse et arts de rue en plein air. Une journée ouverte à '
        'tous pour découvrir les talents de Dakar face à la mer.',
    featured: true,
  ),
  Event(
    id: 'bass-club',
    title: 'Bass Club Dakar',
    category: EventCategory.concert,
    genre: 'DJ set',
    venue: 'Almadies',
    city: 'Dakar',
    date: DateTime(2026, 12, 31, 23),
    image: AppAssets.eventClub,
    tagline: "On passe l'année ensemble.",
    description:
        'Lasers, platines et dancefloor jusqu’au bout de la nuit. '
        'Le rendez-vous du Nouvel An pour ceux qui ne veulent pas s’asseoir.',
    ticketTypes: _tiers(5000),
    featured: true,
  ),
  Event(
    id: 'jazz-sous-les-etoiles',
    title: 'Jazz sous les étoiles',
    category: EventCategory.concert,
    genre: 'Jazz',
    venue: 'Institut français',
    city: 'Dakar',
    date: DateTime(2026, 12, 12, 20),
    image: AppAssets.eventJazz,
    tagline: 'Une soirée tout en douceur.',
    description:
        'Saxophone, contrebasse et standards revisités dans le jardin de '
        "l'Institut. Installez-vous, la nuit s'occupe du reste.",
    ticketTypes: _tiers(2000),
  ),
  Event(
    id: 'dakar-comedy-club',
    title: 'Dakar Comedy Club',
    category: EventCategory.show,
    genre: 'Humour',
    venue: 'Grand Théâtre National',
    city: 'Dakar',
    date: DateTime(2026, 12, 18, 20, 30),
    image: AppAssets.eventComedy,
    tagline: 'Rire, tout simplement.',
    description:
        'Cinq humoristes, un micro et aucune limite. La scène stand-up qui '
        'fait parler tout Dakar revient pour une soirée exceptionnelle.',
    ticketTypes: _tiers(3000),
  ),
  Event(
    id: 'nuit-des-percussions',
    title: 'Nuit des percussions',
    category: EventCategory.show,
    genre: 'Percussions',
    venue: 'Plage de Ngor',
    city: 'Dakar',
    date: DateTime(2027, 1, 16, 19),
    image: AppAssets.eventPercussions,
    tagline: 'Le rythme dans la peau.',
    description:
        'Tambours, feu et sable chaud : un spectacle de percussions en bord de '
        'mer, à vivre au plus près des artistes.',
    ticketTypes: _tiers(1500),
  ),
];

/// Mêmes 3 catégories de billets pour chaque événement payant : x1, x2,5, x5.
List<TicketType> _tiers(int base) => [
  TicketType(
    id: 'standard',
    name: 'Standard',
    description: "Accès à l'événement · Placement libre",
    price: base,
  ),
  TicketType(
    id: 'premium',
    name: 'Premium',
    description: 'Accès prioritaire · Zone dédiée',
    price: base * 5 ~/ 2,
  ),
  TicketType(
    id: 'vip',
    name: 'VIP',
    description: 'Espace réservé · Expérience privilégiée',
    price: base * 5,
  ),
];

Event? findEventById(String id) {
  for (final event in eventsMock) {
    if (event.id == id) return event;
  }
  return null;
}
