import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:edulycee/main.dart';

void main() {
  testWidgets('EduLycee affiche son écran de bienvenue', (
    WidgetTester tester,
  ) async {
    // Construire l'application.
    await tester.pumpWidget(const EduLyceeApp());

    // Vérifier le titre de bienvenue.
    expect(find.text('Bienvenue sur EduLycee'), findsOneWidget);

    // Vérifier le nom de l'application.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
