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

  testWidgets('Le bouton Continuer est désactivé sans sélection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ChoixRolePage()));

    final bouton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Continuer'),
    );

    expect(bouton.onPressed, isNull);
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

  testWidgets('Navigue vers le dashboard Élève', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ChoixRolePage(onRoleContinue: (_) async {})),
    );

    await tester.ensureVisible(find.text('Élève'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Élève'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour, Élève !'), findsOneWidget);
    expect(find.text('Résumé scolaire'), findsOneWidget);
    expect(find.text('Accès rapide'), findsOneWidget);
    expect(find.text('Moyenne /20'), findsOneWidget);
    expect(find.text('Mes notes'), findsOneWidget);
    expect(find.text('Emploi du temps'), findsOneWidget);
    expect(find.text('Mes absences'), findsOneWidget);
    expect(find.text('Devoirs'), findsOneWidget);
  });

  testWidgets('Navigue vers le dashboard Parent', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ChoixRolePage(onRoleContinue: (_) async {})),
    );

    await tester.ensureVisible(find.text('Parent'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Parent'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour, Parent !'), findsOneWidget);
    expect(find.text('Espace Parent'), findsOneWidget);
    expect(find.text('Mon enfant'), findsOneWidget);
    expect(find.text('Ahmed Ben Ali'), findsOneWidget);
    expect(find.text('Résumé scolaire'), findsOneWidget);
    expect(find.text('Suivi de mon enfant'), findsOneWidget);
    expect(find.text('Résultats scolaires'), findsOneWidget);
    expect(find.text('Absences et retards'), findsOneWidget);
    expect(find.text('Emploi du temps'), findsOneWidget);
  });

  testWidgets('Navigue vers le dashboard Professeur', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ChoixRolePage(onRoleContinue: (_) async {})),
    );

    await tester.ensureVisible(find.text('Professeur'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Professeur'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Espace Professeur'), findsOneWidget);
  });

  testWidgets('Navigue vers le dashboard Administration', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ChoixRolePage(onRoleContinue: (_) async {})),
    );

    await tester.ensureVisible(find.text('Administration'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Administration'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Espace Administration'), findsOneWidget);
    expect(find.text('Bonjour, Administrateur !'), findsOneWidget);
    expect(find.text('Gestion des élèves'), findsOneWidget);
    expect(find.text('Gestion des enseignants'), findsOneWidget);
    expect(find.text('Gestion des classes'), findsOneWidget);
    expect(find.text('Gestion des matières'), findsOneWidget);
  });

  testWidgets('Navigue vers le dashboard Vie Scolaire', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: ChoixRolePage(onRoleContinue: (_) async {})),
    );

    await tester.ensureVisible(find.text('Vie Scolaire'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Vie Scolaire'));
    await tester.pump();

    await tester.ensureVisible(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour, Responsable !'), findsOneWidget);
    expect(find.text('Espace Vie Scolaire'), findsOneWidget);
    expect(find.text('Vue générale'), findsOneWidget);
    expect(find.text('Élèves présents'), findsOneWidget);
    expect(find.text('Absents'), findsOneWidget);
    expect(find.text('Retards'), findsOneWidget);
    expect(find.text('Incidents'), findsOneWidget);
    expect(find.text('Gestion de la vie scolaire'), findsOneWidget);
    expect(find.text('Gestion des absences'), findsOneWidget);
    expect(find.text('Gestion des retards'), findsOneWidget);
    expect(find.text('Suivi des incidents'), findsOneWidget);
    expect(find.text('Dossiers des élèves'), findsOneWidget);
  });
}
