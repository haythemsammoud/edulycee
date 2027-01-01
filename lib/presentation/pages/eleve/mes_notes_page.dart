import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/note_repository_impl.dart';
import '../../../domain/entities/note.dart';
import '../../themes/app_theme.dart';

class MesNotesPage extends StatefulWidget {
  const MesNotesPage({super.key});

  @override
  State<MesNotesPage> createState() => _MesNotesPageState();
}

class _MesNotesPageState extends State<MesNotesPage> {
  final NoteRepositoryImpl _repository = NoteRepositoryImpl();

  late Future<List<Note>> _notesFuture;

  static const Map<String, String> _matieres = {
    'math': 'Mathématiques',
    'physique': 'Physique',
    'francais': 'Français',
    'anglais': 'Anglais',
    'informatique': 'Informatique',
  };

  @override
  void initState() {
    super.initState();
    _notesFuture = _chargerNotes();
  }

  Future<List<Note>> _chargerNotes() async {
    final utilisateur = FirebaseAuth.instance.currentUser;

    if (utilisateur == null) {
      throw StateError('Aucun utilisateur connecté.');
    }

    final notes = await _repository.recupererNotesEleve(utilisateur.uid);

    notes.sort((a, b) => b.date.compareTo(a.date));

    return notes;
  }

  void _reessayer() {
    setState(() {
      _notesFuture = _chargerNotes();
    });
  }

  double _calculerMoyenne(List<Note> notes) {
    final totalCoefficients = notes.fold<double>(
      0,
      (total, note) => total + note.coefficient,
    );

    if (totalCoefficients == 0) return 0;

    final totalPondere = notes.fold<double>(
      0,
      (total, note) => total + note.valeur * note.coefficient,
    );

    return totalPondere / totalCoefficients;
  }

  double _calculerCoefficients(List<Note> notes) {
    return notes.fold<double>(0, (total, note) => total + note.coefficient);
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
        child: FutureBuilder<List<Note>>(
          future: _notesFuture,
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
                        size: 48,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Impossible de récupérer vos notes.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Vérifiez votre connexion Internet puis réessayez.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _reessayer,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Réessayer'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final notes = snapshot.data ?? [];

            if (notes.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.assignment_outlined,
                        color: AppTheme.primaryColor,
                        size: 55,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Aucune note disponible',
                        style: TextStyle(
                          color: AppTheme.textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Vos résultats apparaîtront ici dès que '
                        'vos notes seront enregistrées.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                      const SizedBox(height: 16),
                      TextButton.icon(
                        onPressed: _reessayer,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Actualiser'),
                      ),
                    ],
                  ),
                ),
              );
            }

            return _construireContenu(notes);
          },
        ),
      ),
    );
  }

  Widget _construireContenu(List<Note> notes) {
    final moyenne = _calculerMoyenne(notes);
    final coefficients = _calculerCoefficients(notes);

    return SingleChildScrollView(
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
                  '${moyenne.toStringAsFixed(2).replaceAll('.', ',')} / 20',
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
                  valeur: '${notes.length}',
                  icone: Icons.assignment_outlined,
                  couleur: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoCard(
                  titre: 'Coefficients',
                  valeur: coefficients.toStringAsFixed(0),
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

          ...notes.map((note) {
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
                    'Ces résultats sont récupérés directement '
                    'depuis votre base de données Firebase.',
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
  final Note note;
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
