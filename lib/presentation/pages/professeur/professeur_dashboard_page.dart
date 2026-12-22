import 'package:material_ui/material_ui.dart';

import '../role_dashboard_page.dart';

class ProfesseurDashboardPage extends StatelessWidget {
  const ProfesseurDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoleDashboardPage(
      titre: 'Espace Professeur',
      icone: Icons.person_outline,
      couleur: Color(0xFF8B5CF6),
    );
  }
}
