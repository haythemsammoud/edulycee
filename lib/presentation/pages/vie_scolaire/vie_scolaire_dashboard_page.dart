import 'package:material_ui/material_ui.dart';

import '../role_dashboard_page.dart';

class VieScolaireDashboardPage extends StatelessWidget {
  const VieScolaireDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoleDashboardPage(
      titre: 'Espace Vie Scolaire',
      icone: Icons.balance,
      couleur: Color(0xFFEA580C),
    );
  }
}
