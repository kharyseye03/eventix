import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/core/theme/app_theme.dart';
import 'package:eventix/features/events/presentation/screens/event_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpDetail(WidgetTester tester, String eventId) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.dark,
      home: EventDetailScreen(eventId: eventId),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('événement payant : prix et bouton billets', (tester) async {
    await _pumpDetail(tester, 'nuit-electrique');
    expect(find.text('Nuit électrique'), findsOneWidget);
    expect(find.text(AppStrings.chooseTickets), findsOneWidget);
    expect(find.text(AppStrings.noTicketNeeded), findsNothing);
  });

  testWidgets('événement gratuit : « Entrée gratuite », pas de bouton', (tester) async {
    await _pumpDetail(tester, 'festival-des-arts');
    expect(find.text(AppStrings.freeEntry), findsOneWidget);
    expect(find.text(AppStrings.noTicketNeeded), findsOneWidget);
    expect(find.text(AppStrings.chooseTickets), findsNothing);
  });

  testWidgets('id inconnu : message au lieu d\'un plantage', (tester) async {
    await _pumpDetail(tester, 'nexiste-pas');
    expect(find.text(AppStrings.eventNotFound), findsOneWidget);
  });
}
