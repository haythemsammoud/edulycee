import 'package:material_ui/material_ui.dart';

import '../../../data/models/note_model.dart';
import '../../themes/app_theme.dart';

class MesNotesPage extends StatelessWidget {
  const MesNotesPage({super.key});

  // Données de démonstration : Firebase sera intégré ultérieurement.
  static final List<NoteModel> _notes = [
    NoteModel(
      id: '1',
      eleveId: 'eleve_demo',
      matiereId: 'math',
      professeurId: 'prof_1',
      valeur: 15.5,
      coefficient: 3,
      typeEvaluation: 'Devoir de synthèse',
      date: DateTime(2026, 12, 10),
    ),
    NoteModel(
      id: '2',
      eleveId: 'eleve_demo',
      matiereId: 'physique',
      professeurId: 'prof_2',
      valeur: 13,
      coefficient: 2,
      typeEvaluation: 'Devoir surveillé',
      date: DateTime(2026, 12, 8),
    ),
    NoteModel(
      id: '3',
      eleveId: 'eleve_demo',
      matiereId: 'francais',
      professeurId: 'prof_3',
      valeur: 16,
      coefficient: 2,
      typeEvaluation: 'Interrogation',
      date: DateTime(2026, 12, 5),
    ),
    NoteModel(
      id: '4',
      eleveId: 'eleve_demo',
      matiereId: 'anglais',
      professeurId: 'prof_4',
      valeur: 12.5,
      coefficient: 2,
      typeEvaluation: 'Devoir surveillé',
      date: DateTime(2026, 12, 3),
    ),
    NoteModel(
      id: '5',
      eleveId: 'eleve_demo',
      matiereId: 'informatique',
      professeurId: 'prof_5',
      valeur: 14,
      coefficient: 1,
      typeEvaluation: 'Travail pratique',
      date: DateTime(2026, 12, 1),
    ),
  ];

  static const Map<String, String> _matieres = {
    'math': 'Mathématiques',
    'physique': 'Physique',
    'francais': 'Français',
    'anglais': 'Anglais',
    'informatique': 'Informatique',
  };

  double get _moyenneGenerale {
    final totalCoefficients = _notes.fold<double>(
      0,
      (total, note) => total + note.coefficient,
    );

    if (totalCoefficients == 0) return 0;

    final totalPondere = _notes.fold<double>(
      0,
      (total, note) => total + note.valeur * note.coefficient,
    );

    return totalPondere / totalCoefficients;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Mes notes',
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
              // Carte de moyenne générale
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
                    const Row(
                      children: [
                        Icon(Icons.school_outlined, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Moyenne générale',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${_moyenneGenerale.toStringAsFixed(2).replaceAll('.', ',')} / 20',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Calculée à partir des coefficients',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Statistiques
              Row(
                children: [
                  Expanded(
                    child: _InfoCard(
                      titre: 'Évaluations',
                      valeur: '${_notes.length}',
                      icone: Icons.assignment_outlined,
                      couleur: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _InfoCard(
                      titre: 'Coefficients',
                      valeur: _notes
                          .fold<double>(
                            0,
                            (total, note) => total + note.coefficient,
                          )
                          .toStringAsFixed(0),
                      icone: Icons.calculate_outlined,
                      couleur: const Color(0xFF16A085),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Liste des notes
              const Text(
                'Historique des notes',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Retrouvez les résultats de vos évaluations.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 13),
              ),

              const SizedBox(height: 14),

              ..._notes.map((note) {
                final matiere = _matieres[note.matiereId] ?? note.matiereId;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _NoteCard(
                    matiere: matiere,
                    note: note,
                    date: _formaterDate(note.date),
                  ),
                );
              }),

              const SizedBox(height: 12),

              // Information sur les données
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
                        'Ces notes sont des exemples de démonstration. '
                        'Les véritables résultats seront récupérés '
                        'depuis Firebase dans une prochaine étape.',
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

// Carte d'information
class _InfoCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _InfoCard({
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
          Icon(icone, color: couleur, size: 24),
          const SizedBox(height: 12),
          Text(
            valeur,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            titre,
            style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// Carte d'une note
class _NoteCard extends StatelessWidget {
  final String matiere;
  final NoteModel note;
  final String date;

  const _NoteCard({
    required this.matiere,
    required this.note,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final bonneNote = note.valeur >= 10;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book_outlined,
              color: AppTheme.primaryColor,
            ),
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
                  note.typeEvaluation,
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  '$date • Coef. ${note.coefficient.toStringAsFixed(0)}',
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              color: bonneNote
                  ? const Color(0xFFE8F7F0)
                  : const Color(0xFFFFEEEE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${note.valeur.toStringAsFixed(2).replaceAll('.', ',')} / 20',
              style: TextStyle(
                color: bonneNote ? const Color(0xFF16845B) : Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
