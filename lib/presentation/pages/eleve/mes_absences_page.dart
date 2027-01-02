import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/absence_repository_impl.dart';
import '../../../domain/entities/absence.dart';
import '../../themes/app_theme.dart';

class MesAbsencesPage extends StatefulWidget {
  const MesAbsencesPage({super.key});

  @override
  State<MesAbsencesPage> createState() => _MesAbsencesPageState();
}

class _MesAbsencesPageState extends State<MesAbsencesPage> {
  late Future<List<Absence>> _absencesFuture;

  @override
  void initState() {
    super.initState();
    _chargerAbsences();
  }

  void _chargerAbsences() {
    final utilisateur = FirebaseAuth.instance.currentUser;

    if (utilisateur == null) {
      _absencesFuture = Future.error(Exception('Aucun utilisateur connecté.'));
      return;
    }

    _absencesFuture = AbsenceRepositoryImpl().recupererAbsencesEleve(
      utilisateur.uid,
    );
  }

  void _reessayer() {
    setState(() {
      _chargerAbsences();
    });
  }

  String _formaterDate(DateTime date) {
    const mois = [
      'janvier',
      'février',
      'mars',
      'avril',
      'mai',
      'juin',
      'juillet',
      'août',
      'septembre',
      'octobre',
      'novembre',
      'décembre',
    ];

    return '${date.day} ${mois[date.month - 1]} ${date.year}';
  }

  String _nomMatiere(String matiereId) {
    const matieres = {
      'math': 'Mathématiques',
      'mathematiques': 'Mathématiques',
      'physique': 'Physique',
      'francais': 'Français',
      'anglais': 'Anglais',
      'informatique': 'Informatique',
    };

    return matieres[matiereId.toLowerCase()] ?? matiereId;
  }

  @override
  Widget build(BuildContext context) {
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
        child: FutureBuilder<List<Absence>>(
          future: _absencesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: AppTheme.primaryColor),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 45,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Impossible de récupérer les absences.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _reessayer,
                        child: const Text('Réessayer'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final absences = snapshot.data ?? [];

            final totalAbsences = absences.length;
            final absencesJustifiees = absences
                .where((absence) => absence.justifiee)
                .length;
            final absencesNonJustifiees = totalAbsences - absencesJustifiees;

            return SingleChildScrollView(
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

                  if (absences.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE5EAF2)),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.event_available_outlined,
                            color: AppTheme.primaryColor,
                            size: 40,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Aucune absence enregistrée.',
                            style: TextStyle(
                              color: AppTheme.textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...absences.map(
                      (absence) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _AbsenceCard(
                          absence: absence,
                          date: _formaterDate(absence.date),
                          matiere: _nomMatiere(absence.matiereId),
                        ),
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
                            'Les informations affichées proviennent '
                            'de votre dossier scolaire sur Firebase.',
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
            );
          },
        ),
      ),
    );
  }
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
  final Absence absence;
  final String date;
  final String matiere;

  const _AbsenceCard({
    required this.absence,
    required this.date,
    required this.matiere,
  });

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
                      matiere,
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      date,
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
