import 'package:flutter/foundation.dart';

// shortcut: favoris gardés en mémoire et perdus au redémarrage,
// à remplacer par l'API (ou un stockage local) quand l'onglet Favoris sera fait
final ValueNotifier<Set<String>> favoriteEventIds = ValueNotifier({});

void toggleFavorite(String eventId) {
  final ids = {...favoriteEventIds.value};
  if (!ids.remove(eventId)) ids.add(eventId);
  favoriteEventIds.value = ids;
}
