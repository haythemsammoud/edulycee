import 'package:material_ui/material_ui.dart';

import '../../../data/models/note_model.dart';
import '../../themes/app_theme.dart';

class GestionNotesPage extends StatefulWidget {
  const GestionNotesPage({super.key});

  @override
  State<GestionNotesPage> createState() => _GestionNotesPageState();
}

class _GestionNotesPageState extends State<GestionNotesPage> {
  String _classeSelectionnee = 'classe-1';
  String _matiereSelectionnee = 'math';
  String _typeEvaluation = 'Devoir surveillé';

  final List<NoteModel> _notesEnregistrees = [];

  final Map<String, TextEditingController> _controllers = {};

  final Map<String, List<_EleveDemo>> _elevesParClasse = {
    'classe-1': [
      _EleveDemo(id: 'eleve-01', nom: 'Ahmed Ben Ali'),
      _EleveDemo(id: 'eleve-02', nom: 'Yasmine Trabelsi'),
      _EleveDemo(id: 'eleve-03', nom: 'Mohamed Sami'),
      _EleveDemo(id: 'eleve-04', nom: 'Amira Mansouri'),
      _EleveDemo(id: 'eleve-05', nom: 'Omar Khalil'),
    ],
    'classe-2': [
      _EleveDemo(id: 'eleve-11', nom: 'Sarra Ben Salem'),
      _EleveDemo(id: 'eleve-12', nom: 'Youssef Ali'),
      _EleveDemo(id: 'eleve-13', nom: 'Mariem Khaled'),
    ],
    'classe-3': [
      _EleveDemo(id: 'eleve-19', nom: 'Nour Ben Amor'),
      _EleveDemo(id: 'eleve-20', nom: 'Fares Trabelsi'),
      _EleveDemo(id: 'eleve-21', nom: 'Salma Ahmed'),
    ],
  };

  final Map<String, String> _matieres = {
    'math': 'Mathématiques',
    'physique': 'Physique',
    'francais': 'Français',
    'anglais': 'Anglais',
    'informatique': 'Informatique',
  };

  @override
  void initState() {
    super.initState();

    for (final eleves in _elevesParClasse.values) {
      for (final eleve in eleves) {
        _controllers[eleve.id] = TextEditingController();
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  List<_EleveDemo> get _elevesActuels {
    return _elevesParClasse[_classeSelectionnee] ?? [];
  }

  void _enregistrerNotes() {
    final elevesAvecNotes = <NoteModel>[];

    for (final eleve in _elevesActuels) {
      final texte = _controllers[eleve.id]!.text.trim();

      if (texte.isEmpty) continue;

      final valeur = double.tryParse(texte.replaceAll(',', '.'));

      if (valeur == null || valeur < 0 || valeur > 20) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Chaque note doit être comprise entre 0 et 20.'),
          ),
        );
        return;
      }

      elevesAvecNotes.add(
        NoteModel(
          id: 'note-${eleve.id}-${DateTime.now().millisecondsSinceEpoch}',
          eleveId: eleve.id,
          matiereId: _matiereSelectionnee,
          professeurId: 'professeur-demo',
          valeur: valeur,
          coefficient: 2.0,
          typeEvaluation: _typeEvaluation,
          date: DateTime.now(),
        ),
      );
    }

    if (elevesAvecNotes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez saisir au moins une note.')),
      );
      return;
    }

    setState(() {
      _notesEnregistrees.addAll(elevesAvecNotes);

      for (final eleve in _elevesActuels) {
        _controllers[eleve.id]!.clear();
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${elevesAvecNotes.length} note(s) enregistrée(s) avec succès !',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Gestion des notes',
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
            _buildBanniere(),
            const SizedBox(height: 24),
            _buildSelection(),
            const SizedBox(height: 24),
            _buildListeEleves(),
            const SizedBox(height: 20),
            _buildBoutonEnregistrement(),
            const SizedBox(height: 20),
            _buildResume(),
            const SizedBox(height: 16),
            _buildInformation(),
          ],
        ),
      ),
    );
  }

  Widget _buildBanniere() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF16A34A),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saisie des notes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Enregistrez les résultats de vos élèves.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Icon(Icons.edit_note, color: Colors.white, size: 42),
        ],
      ),
    );
  }

  Widget _buildSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Informations de l’évaluation',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 14),
        _buildLabel('Classe'),
        DropdownButtonFormField<String>(
          initialValue: _classeSelectionnee,
          decoration: _decoration(Icons.class_outlined),
          items: const [
            DropdownMenuItem(
              value: 'classe-1',
              child: Text('3ème année secondaire - A'),
            ),
            DropdownMenuItem(
              value: 'classe-2',
              child: Text('2ème année secondaire - B'),
            ),
            DropdownMenuItem(
              value: 'classe-3',
              child: Text('4ème année secondaire - Sciences'),
            ),
          ],
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _classeSelectionnee = value;
            });
          },
        ),
        const SizedBox(height: 14),
        _buildLabel('Matière'),
        DropdownButtonFormField<String>(
          initialValue: _matiereSelectionnee,
          decoration: _decoration(Icons.menu_book_outlined),
          items: _matieres.entries.map((matiere) {
            return DropdownMenuItem(
              value: matiere.key,
              child: Text(matiere.value),
            );
          }).toList(),
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _matiereSelectionnee = value;
            });
          },
        ),
        const SizedBox(height: 14),
        _buildLabel('Type d’évaluation'),
        DropdownButtonFormField<String>(
          initialValue: _typeEvaluation,
          decoration: _decoration(Icons.assignment_outlined),
          items: const [
            DropdownMenuItem(
              value: 'Devoir surveillé',
              child: Text('Devoir surveillé'),
            ),
            DropdownMenuItem(
              value: 'Devoir de synthèse',
              child: Text('Devoir de synthèse'),
            ),
            DropdownMenuItem(
              value: 'Interrogation',
              child: Text('Interrogation'),
            ),
            DropdownMenuItem(
              value: 'Travail pratique',
              child: Text('Travail pratique'),
            ),
          ],
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _typeEvaluation = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildLabel(String titre) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        titre,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppTheme.textColor,
        ),
      ),
    );
  }

  InputDecoration _decoration(IconData icone) {
    return InputDecoration(
      prefixIcon: Icon(icone, color: const Color(0xFF16A34A)),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
    );
  }

  Widget _buildListeEleves() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Liste des élèves (${_elevesActuels.length})',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Saisissez chaque note sur 20.',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        const SizedBox(height: 14),
        ..._elevesActuels.map((eleve) {
          return _EleveNoteCard(
            nom: eleve.nom,
            controller: _controllers[eleve.id]!,
          );
        }),
      ],
    );
  }

  Widget _buildBoutonEnregistrement() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: _enregistrerNotes,
        icon: const Icon(Icons.save_outlined),
        label: const Text(
          'Enregistrer les notes',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF16A34A),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _buildResume() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF16A34A),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '${_notesEnregistrees.length} note(s) enregistrée(s) '
              'pendant cette session.',
              style: const TextStyle(
                color: AppTheme.textColor,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformation() {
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
              'Les élèves et les notes affichés sont des données '
              'de démonstration. Les notes sont conservées '
              'temporairement en mémoire et ne sont pas encore '
              'envoyées vers Firebase.',
              style: TextStyle(fontSize: 12, color: AppTheme.textColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _EleveDemo {
  final String id;
  final String nom;

  const _EleveDemo({required this.id, required this.nom});
}

class _EleveNoteCard extends StatelessWidget {
  final String nom;
  final TextEditingController controller;

  const _EleveNoteCard({required this.nom, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFE8F5E9),
            child: Icon(Icons.person_outline, color: Color(0xFF16A34A)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              nom,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.textColor,
              ),
            ),
          ),
          SizedBox(
            width: 85,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '/20',
                filled: true,
                fillColor: AppTheme.backgroundColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
