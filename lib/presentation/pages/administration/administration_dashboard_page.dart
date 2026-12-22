import 'package:material_ui/material_ui.dart';

import '../role_dashboard_page.dart';

class AdministrationDashboardPage extends StatelessWidget {
  const AdministrationDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoleDashboardPage(
      titre: 'Espace Administration',
      icone: Icons.settings_outlined,
      couleur: Color(0xFFF59E0B),
    );
  }
}
