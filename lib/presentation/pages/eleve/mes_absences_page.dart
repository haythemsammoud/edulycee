import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class MesAbsencesPage extends StatelessWidget {
  const MesAbsencesPage({super.key});

  static const List<_Absence> _absences = [
    _Absence(
      date: '12 décembre 2026',
      matiere: 'Mathématiques',
      horaire: '08:00 - 09:00',
      motif: 'Raison personnelle',
      justifiee: true,
    ),
    _Absence(
      date: '18 décembre 2026',
      matiere: 'Physique',
      horaire: '09:00 - 10:00',
      motif: 'Aucun justificatif fourni',
      justifiee: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalAbsences = _absences.length;
    final absencesJustifiees = _absences
        .where((absence) => absence.justifiee)
        .length;
    final absencesNonJustifiees = totalAbsences - absencesJustifiees;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Mes absences',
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
              // Carte principale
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
                      Icons.event_busy_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Suivi de mes absences',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Consultez votre historique de présence scolaire.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Statistiques
              Row(
                children: [
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Total',
                      valeur: '$totalAbsences',
                      icone: Icons.event_busy_outlined,
                      couleur: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Justifiées',
                      valeur: '$absencesJustifiees',
                      icone: Icons.check_circle_outline,
                      couleur: const Color(0xFF16A085),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Non justifiées',
                      valeur: '$absencesNonJustifiees',
                      icone: Icons.warning_amber_outlined,
                      couleur: const Color(0xFFE67E22),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Historique des absences',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Retrouvez les détails de vos absences.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 13),
              ),

              const SizedBox(height: 16),

              ..._absences.map(
                (absence) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _AbsenceCard(absence: absence),
                ),
              ),

              const SizedBox(height: 8),

              // Information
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
                        'Ces absences sont des données de démonstration. '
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

class _Absence {
  final String date;
  final String matiere;
  final String horaire;
  final String motif;
  final bool justifiee;

  const _Absence({
    required this.date,
    required this.matiere,
    required this.horaire,
    required this.motif,
    required this.justifiee,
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

class _AbsenceCard extends StatelessWidget {
  final _Absence absence;

  const _AbsenceCard({required this.absence});

  @override
  Widget build(BuildContext context) {
    final couleur = absence.justifiee
        ? const Color(0xFF16845B)
        : const Color(0xFFE67E22);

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
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: couleur.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.event_busy_outlined, color: couleur),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      absence.matiere,
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      absence.date,
                      style: const TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.blueGrey),
              const SizedBox(width: 6),
              Text(
                absence.horaire,
                style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            absence.motif,
            style: const TextStyle(color: AppTheme.textColor, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: couleur.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              absence.justifiee ? 'Absence justifiée' : 'Absence non justifiée',
              style: TextStyle(
                color: couleur,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
