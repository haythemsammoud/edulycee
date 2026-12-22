import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';
import '../administration/administration_dashboard_page.dart';
import '../eleve/eleve_dashboard_page.dart';
import '../parent/parent_dashboard_page.dart';
import '../professeur/professeur_dashboard_page.dart';
import '../vie_scolaire/vie_scolaire_dashboard_page.dart';

class ChoixRolePage extends StatefulWidget {
  const ChoixRolePage({super.key});

  @override
  State<ChoixRolePage> createState() => _ChoixRolePageState();
}

class _ChoixRolePageState extends State<ChoixRolePage> {
  String? _roleSelectionne;

  final List<Map<String, dynamic>> _roles = [
    {'nom': 'Élève', 'icone': Icons.school, 'couleur': const Color(0xFF2563EB)},
    {
      'nom': 'Professeur',
      'icone': Icons.person_outline,
      'couleur': const Color(0xFF8B5CF6),
    },
    {
      'nom': 'Parent',
      'icone': Icons.people_outline,
      'couleur': const Color(0xFF16A34A),
    },
    {
      'nom': 'Administration',
      'icone': Icons.settings_outlined,
      'couleur': const Color(0xFFF59E0B),
    },
  ];

  void _selectionnerRole(String role) {
    setState(() {
      _roleSelectionne = role;
    });
  }

  void _continuer() {
    if (_roleSelectionne == null) return;

    late final Widget destination;

    switch (_roleSelectionne) {
      case 'Élève':
        destination = const EleveDashboardPage();

      case 'Professeur':
        destination = const ProfesseurDashboardPage();

      case 'Parent':
        destination = const ParentDashboardPage();

      case 'Administration':
        destination = const AdministrationDashboardPage();

      case 'Vie Scolaire':
        destination = const VieScolaireDashboardPage();

      default:
        return;
    }

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => destination));
  }

  Widget _construireCarteRole({
    required String nom,
    required IconData icone,
    required Color couleur,
  }) {
    final bool selectionne = _roleSelectionne == nom;

    return Card(
      elevation: selectionne ? 4 : 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selectionne ? couleur : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _selectionnerRole(nom),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 42, color: couleur),
              const SizedBox(height: 12),
              Text(
                nom,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              const Text(
                'Choisissez votre profil',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Accédez à votre espace',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),

              const SizedBox(height: 30),

              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.25,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _roles.map((role) {
                  return _construireCarteRole(
                    nom: role['nom'] as String,
                    icone: role['icone'] as IconData,
                    couleur: role['couleur'] as Color,
                  );
                }).toList(),
              ),

              const SizedBox(height: 14),

              SizedBox(
                height: 110,
                child: _construireCarteRole(
                  nom: 'Vie Scolaire',
                  icone: Icons.balance,
                  couleur: const Color(0xFFEA580C),
                ),
              ),

              const SizedBox(height: 28),

              ElevatedButton(
                onPressed: _roleSelectionne == null ? null : _continuer,
                child: const Text('Continuer'),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
