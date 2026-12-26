import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class MesDevoirsPage extends StatelessWidget {
  const MesDevoirsPage({super.key});

  static const List<_Devoir> _devoirs = [
    _Devoir(
      matiere: 'Mathématiques',
      titre: 'Exercices sur les fonctions',
      description: 'Résoudre les exercices 1, 2 et 3 de la série.',
      dateLimite: '28 décembre 2026',
      statut: 'À faire',
    ),
    _Devoir(
      matiere: 'Physique',
      titre: 'Travail sur l’énergie',
      description: 'Réviser le cours et terminer les applications.',
      dateLimite: '27 décembre 2026',
      statut: 'Terminé',
    ),
    _Devoir(
      matiere: 'Français',
      titre: 'Production écrite',
      description: 'Rédiger un texte sur la vie scolaire.',
      dateLimite: '24 décembre 2026',
      statut: 'En retard',
    ),
    _Devoir(
      matiere: 'Informatique',
      titre: 'Exercice d’algorithmique',
      description: 'Écrire un algorithme utilisant une boucle.',
      dateLimite: '30 décembre 2026',
      statut: 'À faire',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final total = _devoirs.length;
    final termines = _devoirs
        .where((devoir) => devoir.statut == 'Terminé')
        .length;
    final aFaire = _devoirs
        .where((devoir) => devoir.statut == 'À faire')
        .length;
    final enRetard = _devoirs
        .where((devoir) => devoir.statut == 'En retard')
        .length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Mes devoirs',
          style: TextStyle(
            color: AppTheme.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.menu_book_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Suivi de mes devoirs',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Retrouvez vos travaux à préparer et leurs dates limites.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Total',
                      valeur: '$total',
                      icone: Icons.assignment_outlined,
                      couleur: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Terminés',
                      valeur: '$termines',
                      icone: Icons.check_circle_outline,
                      couleur: const Color(0xFF16A085),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'À faire',
                      valeur: '$aFaire',
                      icone: Icons.pending_actions_outlined,
                      couleur: const Color(0xFFE67E22),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              _StatistiqueCard(
                titre: 'En retard',
                valeur: '$enRetard',
                icone: Icons.warning_amber_outlined,
                couleur: const Color(0xFFE74C3C),
              ),

              const SizedBox(height: 28),

              const Text(
                'Liste des devoirs',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Consultez les travaux demandés par vos professeurs.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 13),
              ),

              const SizedBox(height: 16),

              ..._devoirs.map(
                (devoir) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _DevoirCard(devoir: devoir),
                ),
              ),

              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5EAF2)),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: AppTheme.primaryColor),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Ces devoirs sont des données de démonstration. '
                        'Les informations réelles seront récupérées '
                        'depuis Firebase ultérieurement.',
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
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

class _Devoir {
  final String matiere;
  final String titre;
  final String description;
  final String dateLimite;
  final String statut;

  const _Devoir({
    required this.matiere,
    required this.titre,
    required this.description,
    required this.dateLimite,
    required this.statut,
  });
}

class _StatistiqueCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _StatistiqueCard({
    required this.titre,
    required this.valeur,
    required this.icone,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Column(
        children: [
          Icon(icone, color: couleur, size: 23),
          const SizedBox(height: 10),
          Text(
            valeur,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.blueGrey, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _DevoirCard extends StatelessWidget {
  final _Devoir devoir;

  const _DevoirCard({required this.devoir});

  @override
  Widget build(BuildContext context) {
    final couleur = switch (devoir.statut) {
      'Terminé' => const Color(0xFF16845B),
      'En retard' => const Color(0xFFE74C3C),
      _ => const Color(0xFFE67E22),
    };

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
          Row(
            children: [
              Expanded(
                child: Text(
                  devoir.matiere,
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: couleur.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  devoir.statut,
                  style: TextStyle(
                    color: couleur,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            devoir.titre,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            devoir.description,
            style: const TextStyle(
              color: Colors.blueGrey,
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Colors.blueGrey,
              ),
              const SizedBox(width: 7),
              Text(
                'Date limite : ${devoir.dateLimite}',
                style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
