import 'package:material_ui/material_ui.dart';

import '../themes/app_theme.dart';

class RoleDashboardPage extends StatelessWidget {
  final String titre;
  final IconData icone;
  final Color couleur;

  const RoleDashboardPage({
    super.key,
    required this.titre,
    required this.icone,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(titre),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 80, color: couleur),
              const SizedBox(height: 24),
              Text(
                'Bienvenue dans votre espace',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                titre,
                style: TextStyle(
                  fontSize: 18,
                  color: couleur,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Votre tableau de bord sera bientôt disponible.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
