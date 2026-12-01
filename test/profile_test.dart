import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/core/router/app_router.dart';
import 'package:eventix/features/auth/data/session_mock.dart';
import 'package:eventix/features/booking/data/bookings_mock.dart';
import 'package:eventix/features/events/data/events_mock.dart';
import 'package:eventix/features/events/data/favorites_mock.dart';
import 'package:eventix/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:eventix/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Profil : numéro, compteurs, puis déconnexion', (tester) async {
    tester.view.physicalSize = const Size(1080, 4500);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    signedInPhone = '+221 77 123 45 67';
    favoriteEventIds.value = {'nuit-electrique', 'jazz-sous-les-etoiles'};
    final event = findEventById('nuit-electrique')!;
    bookings.value = [];
    createBooking(event: event, ticket: event.ticketTypes.first, quantity: 1);

    await tester.pumpWidget(const EventixApp());
    appRouter.go(AppRoutes.profile);
    await tester.pumpAndSettle();

    expect(find.text('+221 77 123 45 67'), findsOneWidget);
    expect(find.text('2'), findsOneWidget); // favoris
    expect(find.text('1'), findsOneWidget); // billet à venir
    expect(find.text(AppStrings.statUpcoming(1)), findsOneWidget);

    await tester.tap(find.text(AppStrings.logout));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(signedInPhone, isNull);
  });
}
