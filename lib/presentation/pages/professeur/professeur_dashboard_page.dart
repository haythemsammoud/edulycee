import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';
import 'mes_classes_page.dart';
import 'gestion_notes_page.dart';
import 'suivi_evaluations_page.dart';

class ProfesseurDashboardPage extends StatelessWidget {
  const ProfesseurDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        automaticallyImplyLeading: false,
        title: const Text(
          'EduLycee',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Aucune nouvelle notification.')),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xFFEDE9FE),
              child: Icon(Icons.person_outline, color: Color(0xFF8B5CF6)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBienvenue(),
            const SizedBox(height: 24),
            const Text(
              'Vue générale',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 14),
            _buildStatistiques(),
            const SizedBox(height: 28),
            const Text(
              'Mes activités',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 14),
            _buildActivites(context),
            const SizedBox(height: 24),
            _buildInformation(),
          ],
        ),
      ),
    );
  }

  Widget _buildBienvenue() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF8B5CF6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour, Professeur !',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Bienvenue dans votre espace de travail.',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          SizedBox(height: 18),
          Row(
            children: [
              Icon(Icons.school_outlined, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'Espace Professeur',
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
              child: _ProfStatCard(
                titre: 'Mes classes',
                valeur: '3',
                icone: Icons.class_outlined,
                couleur: Color(0xFF2563EB),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _ProfStatCard(
                titre: 'Mes élèves',
                valeur: '75',
                icone: Icons.groups_outlined,
                couleur: Color(0xFF16A34A),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _ProfStatCard(
                titre: 'Notes à saisir',
                valeur: '12',
                icone: Icons.edit_note,
                couleur: Color(0xFFF59E0B),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _ProfStatCard(
                titre: 'Évaluations',
                valeur: '8',
                icone: Icons.assignment_outlined,
                couleur: Color(0xFF8B5CF6),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActivites(BuildContext context) {
    return Column(
      children: [
        _ProfActivityCard(
          titre: 'Mes classes',
          description: 'Consulter les classes attribuées.',
          icone: Icons.class_outlined,
          couleur: const Color(0xFF2563EB),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const MesClassesPage()),
            );
          },
        ),
        const SizedBox(height: 12),
        _ProfActivityCard(
          titre: 'Gestion des notes',
          description: 'Saisir et consulter les notes des élèves.',
          icone: Icons.edit_note,
          couleur: const Color(0xFF16A34A),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const GestionNotesPage()),
            );
          },
        ),
        const SizedBox(height: 12),
        _ProfActivityCard(
          titre: 'Suivi des évaluations',
          description: 'Planifier et consulter les évaluations.',
          icone: Icons.assignment_outlined,
          couleur: const Color(0xFF8B5CF6),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const SuiviEvaluationsPage(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInformation() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppTheme.primaryColor),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Les statistiques affichées sont des données '
              'de démonstration. La gestion réelle des classes '
              'et des notes sera intégrée progressivement.',
              style: TextStyle(fontSize: 12, color: AppTheme.textColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfStatCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _ProfStatCard({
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
          Text(titre, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ProfActivityCard extends StatelessWidget {
  final String titre;
  final String description;
  final IconData icone;
  final Color couleur;
  final VoidCallback onTap;

  const _ProfActivityCard({
    required this.titre,
    required this.description,
    required this.icone,
    required this.couleur,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: couleur.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icone, color: couleur, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titre,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
