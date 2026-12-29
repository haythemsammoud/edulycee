import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';
import 'gestion_eleves_page.dart';
import 'gestion_enseignants_page.dart';
import 'gestion_classes_page.dart';
import 'gestion_matieres_page.dart';

class AdministrationDashboardPage extends StatelessWidget {
  const AdministrationDashboardPage({super.key});

  void _afficherMessage(BuildContext context, String fonctionnalite) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$fonctionnalite sera disponible prochainement.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        title: const Text(
          'EduLycee',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _afficherMessage(context, 'Notifications'),
            icon: const Icon(Icons.notifications_none),
            tooltip: 'Notifications',
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xFFFFF3DB),
              child: Icon(
                Icons.admin_panel_settings_outlined,
                color: Color(0xFFF59E0B),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBienvenue(),
              const SizedBox(height: 26),

              const Text(
                'Vue générale',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 14),

              _buildStatistiques(),

              const SizedBox(height: 28),

              const Text(
                'Gestion de l’établissement',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 14),

              _buildGestion(context),

              const SizedBox(height: 24),

              _buildInformation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBienvenue() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour, Administrateur !',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Gérez votre établissement scolaire '
            'depuis un seul espace.',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          SizedBox(height: 18),
          Row(
            children: [
              Icon(
                Icons.admin_panel_settings_outlined,
                color: Colors.white,
                size: 21,
              ),
              SizedBox(width: 8),
              Text(
                'Espace Administration',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatistiques() {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _AdminStatCard(
                titre: 'Élèves',
                valeur: '450',
                icone: Icons.school_outlined,
                couleur: Color(0xFF2563EB),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _AdminStatCard(
                titre: 'Enseignants',
                valeur: '35',
                icone: Icons.people_outline,
                couleur: Color(0xFF16A34A),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _AdminStatCard(
                titre: 'Classes',
                valeur: '18',
                icone: Icons.class_outlined,
                couleur: Color(0xFFF59E0B),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _AdminStatCard(
                titre: 'Matières',
                valeur: '12',
                icone: Icons.menu_book_outlined,
                couleur: Color(0xFF8B5CF6),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGestion(BuildContext context) {
    return Column(
      children: [
        _AdminAccessCard(
          titre: 'Gestion des élèves',
          description: 'Consulter et gérer les élèves.',
          icone: Icons.school_outlined,
          couleur: const Color(0xFF2563EB),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GestionElevesPage(),
              ),
            );
          },
        ),
        const SizedBox(height: 12),

        _AdminAccessCard(
          titre: 'Gestion des enseignants',
          description: 'Consulter et gérer les enseignants.',
          icone: Icons.people_outline,
          couleur: const Color(0xFF16A34A),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GestionEnseignantsPage(),
              ),
            );
          },
        ),
        const SizedBox(height: 12),

        _AdminAccessCard(
          titre: 'Gestion des classes',
          description: 'Organiser les classes de l’établissement.',
          icone: Icons.class_outlined,
          couleur: const Color(0xFFF59E0B),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GestionClassesPage(),
              ),
            );
          },
        ),
        const SizedBox(height: 12),

        _AdminAccessCard(
          titre: 'Gestion des matières',
          description: 'Consulter les matières enseignées.',
          icone: Icons.menu_book_outlined,
          couleur: const Color(0xFF8B5CF6),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const GestionMatieresPage(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppTheme.primaryColor),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Les statistiques affichées sont des données '
              'de démonstration. Les fonctionnalités de gestion '
              'seront développées progressivement.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.blueGrey,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminStatCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _AdminStatCard({
    required this.titre,
    required this.valeur,
    required this.icone,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: couleur, size: 27),
          const SizedBox(height: 12),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}

class _AdminAccessCard extends StatelessWidget {
  final String titre;
  final String description;
  final IconData icone;
  final Color couleur;
  final VoidCallback onTap;

  const _AdminAccessCard({
    required this.titre,
    required this.description,
    required this.icone,
    required this.couleur,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE5EAF2)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: couleur.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icone, color: couleur),
        ),
        title: Text(
          titre,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textColor,
          ),
        ),
        subtitle: Text(description, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.blueGrey,
        ),
        onTap: onTap,
      ),
    );
  }
}
