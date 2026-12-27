import 'package:material_ui/material_ui.dart';

import '../../../data/models/note_model.dart';
import '../../themes/app_theme.dart';

class ResultatsScolairesPage extends StatelessWidget {
  const ResultatsScolairesPage({super.key});

  static final List<NoteModel> _notes = [
    NoteModel(
      id: 'note-parent-1',
      eleveId: 'eleve-demo-1',
      matiereId: 'math',
      professeurId: 'professeur-demo-1',
      valeur: 15.5,
      coefficient: 3.0,
      typeEvaluation: 'Devoir de synthèse',
      date: DateTime(2026, 12, 10),
    ),
    NoteModel(
      id: 'note-parent-2',
      eleveId: 'eleve-demo-1',
      matiereId: 'physique',
      professeurId: 'professeur-demo-1',
      valeur: 13,
      coefficient: 2.0,
      typeEvaluation: 'Devoir surveillé',
      date: DateTime(2026, 12, 8),
    ),
    NoteModel(
      id: 'note-parent-3',
      eleveId: 'eleve-demo-1',
      matiereId: 'francais',
      professeurId: 'professeur-demo-1',
      valeur: 16,
      coefficient: 2.0,
      typeEvaluation: 'Interrogation',
      date: DateTime(2026, 12, 5),
    ),
    NoteModel(
      id: 'note-parent-4',
      eleveId: 'eleve-demo-1',
      matiereId: 'anglais',
      professeurId: 'professeur-demo-1',
      valeur: 12.5,
      coefficient: 2.0,
      typeEvaluation: 'Devoir surveillé',
      date: DateTime(2026, 12, 3),
    ),
    NoteModel(
      id: 'note-parent-5',
      eleveId: 'eleve-demo-1',
      matiereId: 'informatique',
      professeurId: 'professeur-demo-1',
      valeur: 14,
      coefficient: 1.0,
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

  double get _moyenne {
    double total = 0;
    double totalCoefficients = 0;

    for (final note in _notes) {
      total += note.valeur * note.coefficient;
      totalCoefficients += note.coefficient;
    }

    return total / totalCoefficients;
  }

  double get _totalCoefficients {
    return _notes.fold<double>(0.0, (total, note) => total + note.coefficient);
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
        title: const Text(
          'Résultats scolaires',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMoyenneCard(),
            const SizedBox(height: 20),
            _buildStatistiques(),
            const SizedBox(height: 28),
            const Text(
              'Historique des notes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Consultez les résultats des évaluations de votre enfant.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ..._notes.map(
              (note) => _ParentNoteCard(
                note: note,
                matiere: _matieres[note.matiereId] ?? note.matiereId,
                date: _formaterDate(note.date),
              ),
            ),
            const SizedBox(height: 16),
            const _ParentInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildMoyenneCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.school_outlined, color: Colors.white, size: 32),
          const SizedBox(height: 16),
          const Text(
            'Moyenne générale de votre enfant',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(height: 8),
          Text(
            '${_moyenne.toStringAsFixed(2).replaceAll('.', ',')} / 20',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Calculée à partir des coefficients',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistiques() {
    return Row(
      children: [
        Expanded(
          child: _ParentStatCard(
            titre: 'Évaluations',
            valeur: '${_notes.length}',
            icone: Icons.assignment_outlined,
            couleur: Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ParentStatCard(
            titre: 'Coefficients',
            valeur: _totalCoefficients.toStringAsFixed(0),
            icone: Icons.calculate_outlined,
            couleur: Colors.orange,
          ),
        ),
      ],
    );
  }
}

class _ParentStatCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _ParentStatCard({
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
          Icon(icone, color: couleur, size: 26),
          const SizedBox(height: 12),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 24,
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

class _ParentNoteCard extends StatelessWidget {
  final NoteModel note;
  final String matiere;
  final String date;

  const _ParentNoteCard({
    required this.note,
    required this.matiere,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final bool reussite = note.valeur >= 10;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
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
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  note.typeEvaluation,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  'Coefficient : ${note.coefficient.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${note.valeur.toStringAsFixed(2).replaceAll('.', ',')} /20',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: reussite ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}

class _ParentInfoCard extends StatelessWidget {
  const _ParentInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
              'Ces résultats sont des données de démonstration. '
              'La connexion aux données réelles sera intégrée '
              'ultérieurement.',
              style: TextStyle(fontSize: 12, color: AppTheme.textColor),
            ),
          ),
        ],
      ),
    );
  }
}
