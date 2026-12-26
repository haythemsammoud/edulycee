import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';
import 'mes_notes_page.dart';
import 'emploi_du_temps_page.dart';
import 'mes_absences_page.dart';
import 'mes_devoirs_page.dart';

class EleveDashboardPage extends StatelessWidget {
  const EleveDashboardPage({super.key});

  void _afficherMessage(BuildContext context, String fonctionnalite) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$fonctionnalite sera bientôt disponible.'),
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
              backgroundColor: Color(0xFFE8EEFF),
              child: Text(
                'EL',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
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
              // Bienvenue
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bonjour, Élève !',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bienvenue dans votre espace scolaire.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Row(
                      children: [
                        Icon(
                          Icons.school_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Espace Élève',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Statistiques
              const Text(
                'Résumé scolaire',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 14),

              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 550 ? 3 : 2;

                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.35,
                    children: const [
                      _StatCard(
                        titre: 'Moyenne',
                        valeur: '14,35',
                        unite: '/20',
                        icone: Icons.trending_up,
                        couleur: AppTheme.primaryColor,
                      ),
                      _StatCard(
                        titre: 'Notes',
                        valeur: '8',
                        unite: ' évaluations',
                        icone: Icons.assignment_outlined,
                        couleur: Color(0xFF16A085),
                      ),
                      _StatCard(
                        titre: 'Absences',
                        valeur: '2',
                        unite: ' absences',
                        icone: Icons.event_busy_outlined,
                        couleur: AppTheme.accentColor,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 28),

              // Accès rapide
              const Text(
                'Accès rapide',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 14),

              _QuickAccessCard(
                titre: 'Mes notes',
                description: 'Consulter vos notes et résultats.',
                icone: Icons.grade_outlined,
                couleur: AppTheme.primaryColor,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const MesNotesPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              _QuickAccessCard(
                titre: 'Emploi du temps',
                description: 'Consulter votre planning des cours.',
                icone: Icons.calendar_month_outlined,
                couleur: const Color(0xFF16A085),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const EmploiDuTempsPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              _QuickAccessCard(
                titre: 'Mes absences',
                description: 'Suivre vos absences et retards.',
                icone: Icons.event_busy_outlined,
                couleur: AppTheme.accentColor,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const MesAbsencesPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              _QuickAccessCard(
                titre: 'Devoirs',
                description: 'Retrouver les devoirs à préparer.',
                icone: Icons.menu_book_outlined,
                couleur: const Color(0xFF8B5CF6),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const MesDevoirsPage(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Information
              Container(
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
                        'Les informations affichées sont des exemples. '
                        'La connexion aux données scolaires sera ajoutée '
                        'dans les prochaines étapes.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blueGrey,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Carte statistique
class _StatCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final String unite;
  final IconData icone;
  final Color couleur;

  const _StatCard({
    required this.titre,
    required this.valeur,
    required this.unite,
    required this.icone,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icone, color: couleur, size: 25),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                valeur,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              Text(
                '$titre $unite',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Carte d'accès rapide
class _QuickAccessCard extends StatelessWidget {
  final String titre;
  final String description;
  final IconData icone;
  final Color couleur;
  final VoidCallback onTap;

  const _QuickAccessCard({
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
