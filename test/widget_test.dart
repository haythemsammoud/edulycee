import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:edulycee/main.dart';
import 'package:edulycee/presentation/pages/accueil/splash_page.dart';

void main() {
  testWidgets('EduLycee affiche son écran de démarrage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EduLyceeApp());

    // Vérifier que l'écran Splash est affiché.
    expect(find.byType(SplashPage), findsOneWidget);

    // Vérifier le nom de l'application.
    expect(find.text('DEVMOB-EduLycee'), findsOneWidget);

    // Vérifier la description.
    expect(
      find.text('Application Mobile\nde Gestion des Notes Lycée'),
      findsOneWidget,
    );

    // Vérifier l'indicateur de chargement.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
