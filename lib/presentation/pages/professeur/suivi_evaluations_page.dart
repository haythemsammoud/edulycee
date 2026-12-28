import 'package:material_ui/material_ui.dart';

import '../../../data/models/evaluation_model.dart';
import '../../themes/app_theme.dart';

class SuiviEvaluationsPage extends StatefulWidget {
  const SuiviEvaluationsPage({super.key});

  @override
  State<SuiviEvaluationsPage> createState() => _SuiviEvaluationsPageState();
}

class _SuiviEvaluationsPageState extends State<SuiviEvaluationsPage> {
  final List<EvaluationModel> _evaluations = [
    EvaluationModel(
      id: 'eval-1',
      titre: 'Devoir de mathématiques',
      matiereId: 'Mathématiques',
      professeurId: 'professeur-demo',
      classeId: '3ème année secondaire A',
      type: 'Devoir surveillé',
      date: DateTime.now().add(const Duration(days: 3)),
      coefficient: 2,
      noteMaximale: 20,
      description: 'Évaluation sur le chapitre des fonctions.',
    ),
    EvaluationModel(
      id: 'eval-2',
      titre: 'Interrogation de physique',
      matiereId: 'Physique',
      professeurId: 'professeur-demo',
      classeId: '2ème année secondaire B',
      type: 'Interrogation',
      date: DateTime.now().add(const Duration(days: 5)),
      coefficient: 1,
      noteMaximale: 20,
      description: 'Révision du dernier cours.',
    ),
    EvaluationModel(
      id: 'eval-3',
      titre: 'Devoir de français',
      matiereId: 'Français',
      professeurId: 'professeur-demo',
      classeId: '4ème année secondaire Sciences',
      type: 'Devoir de synthèse',
      date: DateTime.now().subtract(const Duration(days: 2)),
      coefficient: 2,
      noteMaximale: 20,
    ),
  ];

  final List<String> _matieres = [
    'Mathématiques',
    'Physique',
    'Français',
    'Anglais',
    'Informatique',
  ];

  final List<String> _classes = [
    '3ème année secondaire A',
    '2ème année secondaire B',
    '4ème année secondaire Sciences',
  ];

  final List<String> _types = [
    'Devoir surveillé',
    'Devoir de synthèse',
    'Interrogation',
    'Travail pratique',
  ];

  String _filtre = 'Toutes';

  List<EvaluationModel> get _evaluationsFiltrees {
    if (_filtre == 'Toutes') {
      return _evaluations;
    }

    if (_filtre == 'À venir') {
      return _evaluations.where((e) => e.date.isAfter(DateTime.now())).toList();
    }

    return _evaluations.where((e) => !e.date.isAfter(DateTime.now())).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Suivi des évaluations',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterEvaluation,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _construireStatistiques(),
            const SizedBox(height: 24),
            const Text(
              'Mes évaluations',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 14),
            _construireFiltres(),
            const SizedBox(height: 16),
            if (_evaluationsFiltrees.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('Aucune évaluation dans cette catégorie.'),
                ),
              )
            else
              ..._evaluationsFiltrees.map(_construireCarte),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _construireStatistiques() {
    final aVenir = _evaluations
        .where((e) => e.date.isAfter(DateTime.now()))
        .length;

    final terminees = _evaluations.length - aVenir;

    return Row(
      children: [
        Expanded(
          child: _statCard(
            'Total',
            _evaluations.length.toString(),
            Icons.assignment_outlined,
            const Color(0xFF2563EB),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            'À venir',
            aVenir.toString(),
            Icons.calendar_month_outlined,
            const Color(0xFFF59E0B),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            'Terminées',
            terminees.toString(),
            Icons.check_circle_outline,
            const Color(0xFF16A34A),
          ),
        ),
      ],
    );
  }

  Widget _statCard(String titre, String valeur, IconData icone, Color couleur) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icone, color: couleur, size: 25),
          const SizedBox(height: 8),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(titre, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _construireFiltres() {
    return Wrap(
      spacing: 8,
      children: ['Toutes', 'À venir', 'Terminées'].map((filtre) {
        final selectionne = _filtre == filtre;

        return ChoiceChip(
          label: Text(filtre),
          selected: selectionne,
          selectedColor: AppTheme.primaryColor,
          labelStyle: TextStyle(
            color: selectionne ? Colors.white : AppTheme.textColor,
            fontWeight: FontWeight.w600,
          ),
          onSelected: (_) {
            setState(() {
              _filtre = filtre;
            });
          },
        );
      }).toList(),
    );
  }

  Widget _construireCarte(EvaluationModel evaluation) {
    final terminee = !evaluation.date.isAfter(DateTime.now());

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE9FE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.assignment_outlined,
                  color: Color(0xFF8B5CF6),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      evaluation.titre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      evaluation.matiereId,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _afficherDetails(evaluation),
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          _ligneInfo(Icons.school_outlined, evaluation.classeId),
          const SizedBox(height: 9),
          _ligneInfo(
            Icons.calendar_today_outlined,
            _formaterDate(evaluation.date),
          ),
          const SizedBox(height: 9),
          _ligneInfo(Icons.category_outlined, evaluation.type),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Coefficient : ${evaluation.coefficient}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                '${evaluation.noteMaximale.toStringAsFixed(0)} points',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textColor,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: terminee
                      ? const Color(0xFFDCFCE7)
                      : const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  terminee ? 'Terminée' : 'À venir',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: terminee
                        ? const Color(0xFF15803D)
                        : const Color(0xFFB45309),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ligneInfo(IconData icone, String texte) {
    return Row(
      children: [
        Icon(icone, size: 17, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texte,
            style: const TextStyle(fontSize: 12, color: AppTheme.textColor),
          ),
        ),
      ],
    );
  }

  String _formaterDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  void _afficherDetails(EvaluationModel evaluation) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(evaluation.titre),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Matière : ${evaluation.matiereId}'),
              Text('Classe : ${evaluation.classeId}'),
              Text('Type : ${evaluation.type}'),
              Text('Date : ${_formaterDate(evaluation.date)}'),
              Text('Coefficient : ${evaluation.coefficient}'),
              Text('Note maximale : ${evaluation.noteMaximale}'),
              if (evaluation.description != null) ...[
                const SizedBox(height: 10),
                Text('Description : ${evaluation.description}'),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _ajouterEvaluation() async {
    String titre = '';
    String description = '';
    String coefficientTexte = '1';
    String noteMaxTexte = '20';

    String matiere = _matieres.first;
    String classe = _classes.first;
    String type = _types.first;

    DateTime date = DateTime.now().add(const Duration(days: 1));

    final formKey = GlobalKey<FormState>();

    final resultat = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nouvelle évaluation'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Titre de l’évaluation',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) {
                          titre = value?.trim() ?? '';
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Saisissez un titre';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: matiere,
                        decoration: const InputDecoration(
                          labelText: 'Matière',
                          border: OutlineInputBorder(),
                        ),
                        items: _matieres
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              matiere = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: classe,
                        decoration: const InputDecoration(
                          labelText: 'Classe',
                          border: OutlineInputBorder(),
                        ),
                        items: _classes
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              classe = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: type,
                        decoration: const InputDecoration(
                          labelText: 'Type d’évaluation',
                          border: OutlineInputBorder(),
                        ),
                        items: _types
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              type = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Date de l’évaluation'),
                        subtitle: Text(_formaterDate(date)),
                        trailing: const Icon(Icons.calendar_month),
                        onTap: () async {
                          final choisie = await showDatePicker(
                            context: dialogContext,
                            initialDate: date,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );

                          if (choisie != null) {
                            setDialogState(() {
                              date = choisie;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        initialValue: '1',
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Coefficient',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) {
                          coefficientTexte = value?.trim() ?? '1';
                        },
                        validator: (value) {
                          final nombre = double.tryParse(
                            value?.replaceAll(',', '.') ?? '',
                          );

                          if (nombre == null || nombre <= 0) {
                            return 'Coefficient invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        initialValue: '20',
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Note maximale',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) {
                          noteMaxTexte = value?.trim() ?? '20';
                        },
                        validator: (value) {
                          final nombre = double.tryParse(
                            value?.replaceAll(',', '.') ?? '',
                          );

                          if (nombre == null || nombre <= 0) {
                            return 'Note maximale invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Description (facultative)',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) {
                          description = value?.trim() ?? '';
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext, false);
                  },
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      Navigator.pop(dialogContext, true);
                    }
                  },
                  child: const Text('Enregistrer'),
                ),
              ],
            );
          },
        );
      },
    );

    if (!mounted || resultat != true) {
      return;
    }

    setState(() {
      _evaluations.insert(
        0,
        EvaluationModel(
          id: 'eval-${DateTime.now().millisecondsSinceEpoch}',
          titre: titre,
          matiereId: matiere,
          professeurId: 'professeur-demo',
          classeId: classe,
          type: type,
          date: date,
          coefficient: double.parse(coefficientTexte.replaceAll(',', '.')),
          noteMaximale: double.parse(noteMaxTexte.replaceAll(',', '.')),
          description: description.isEmpty ? null : description,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Évaluation ajoutée avec succès.')),
    );
  }
}
