import 'package:material_ui/material_ui.dart';

import 'presentation/pages/accueil/splash_page.dart';
import 'presentation/themes/app_theme.dart';

void main() {
  runApp(const EduLyceeApp());
}

class EduLyceeApp extends StatelessWidget {
  const EduLyceeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduLycee',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
