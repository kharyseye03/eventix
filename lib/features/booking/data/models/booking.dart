import '../../../events/data/models/event.dart';

/// Une commande payée : un type de billet, en une ou plusieurs places.
class Booking {
  const Booking({
    required this.reference,
    required this.event,
    required this.ticket,
    required this.quantity,
  });

  /// Référence imprimée sous le QR code (« EV-1220-04217 »).
  final String reference;
  final Event event;
  final TicketType ticket;
  final int quantity;

  int get subtotal => ticket.price * quantity;
  int get serviceFee => serviceFeeFor(subtotal);
  int get total => subtotal + serviceFee;

  /// L'événement n'a pas encore eu lieu.
  bool get isUpcoming => event.date.isAfter(DateTime.now());
}

// shortcut: frais fixés à 10 % côté app, à remplacer par le montant calculé par l'API
int serviceFeeFor(int subtotal) => subtotal ~/ 10;
