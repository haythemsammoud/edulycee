import 'package:material_ui/material_ui.dart';

import '../role_dashboard_page.dart';

class EleveDashboardPage extends StatelessWidget {
  const EleveDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoleDashboardPage(
      titre: 'Espace Élève',
      icone: Icons.school,
      couleur: Color(0xFF2563EB),
    );
  }
}
