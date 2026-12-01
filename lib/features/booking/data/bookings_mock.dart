import 'package:flutter/foundation.dart';

import '../../events/data/events_mock.dart';
import '../../events/data/models/event.dart';
import 'models/booking.dart';

// shortcut: réservations gardées en mémoire et perdues au redémarrage, sans vrai paiement,
// à remplacer par l'API de paiement Mobile Money et de réservation
// Démarre avec le billet de la maquette pour que l'onglet « Billets » ne soit pas vide
final ValueNotifier<List<Booking>> bookings = ValueNotifier([
  Booking(
    reference: 'EV-1220-00842',
    event: eventsMock.first,
    ticket: eventsMock.first.ticketTypes.first,
    quantity: 1,
  ),
]);

Booking createBooking({
  required Event event,
  required TicketType ticket,
  required int quantity,
}) {
  final now = DateTime.now();
  final month = now.month.toString().padLeft(2, '0');
  final day = now.day.toString().padLeft(2, '0');
  final number = (now.millisecondsSinceEpoch % 100000).toString().padLeft(
    5,
    '0',
  );
  final booking = Booking(
    reference: 'EV-$month$day-$number',
    event: event,
    ticket: ticket,
    quantity: quantity,
  );
  // Nouvelle liste : prévient l'onglet « Billets » déjà ouvert
  bookings.value = [...bookings.value, booking];
  return booking;
}

Booking? findBooking(String reference) {
  for (final booking in bookings.value) {
    if (booking.reference == reference) return booking;
  }
  return null;
}
