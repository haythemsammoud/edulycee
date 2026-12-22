import 'package:material_ui/material_ui.dart';

import '../role_dashboard_page.dart';

class ParentDashboardPage extends StatelessWidget {
  const ParentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoleDashboardPage(
      titre: 'Espace Parent',
      icone: Icons.people_outline,
      couleur: Color(0xFF16A34A),
    );
  }
}
