import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:edulycee/presentation/pages/auth/choix_role_page.dart';

void main() {
  testWidgets('Affiche les cinq profils', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChoixRolePage()));

    expect(find.text('Choisissez votre profil'), findsOneWidget);
    expect(find.text('Accédez à votre espace'), findsOneWidget);

    expect(find.text('Élève'), findsOneWidget);
    expect(find.text('Professeur'), findsOneWidget);
    expect(find.text('Parent'), findsOneWidget);
    expect(find.text('Administration'), findsOneWidget);
    expect(find.text('Vie Scolaire'), findsOneWidget);
  });

  testWidgets('Permet de sélectionner un profil', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChoixRolePage()));

    await tester.ensureVisible(find.text('Élève'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Élève'));
    await tester.pump();

    final bouton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Continuer'),
    );

    expect(bouton.onPressed, isNotNull);
  });

  testWidgets('Affiche le profil sélectionné après Continuer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ChoixRolePage()));

    await tester.ensureVisible(find.text('Parent'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Parent'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Profil sélectionné : Parent'), findsOneWidget);
  });
}
