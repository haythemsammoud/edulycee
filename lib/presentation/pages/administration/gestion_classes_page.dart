import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionClassesPage extends StatefulWidget {
  const GestionClassesPage({super.key});

  @override
  State<GestionClassesPage> createState() => _GestionClassesPageState();
}

class _GestionClassesPageState extends State<GestionClassesPage> {
  final TextEditingController _rechercheController = TextEditingController();

  final List<Map<String, dynamic>> _classes = [
    {
      'nom': '7ème année A',
      'niveau': '7ème année',
      'specialite': 'Tronc commun',
      'eleves': 28,
    },
    {
      'nom': '8ème année A',
      'niveau': '8ème année',
      'specialite': 'Tronc commun',
      'eleves': 25,
    },
    {
      'nom': '9ème année A',
      'niveau': '9ème année',
      'specialite': 'Tronc commun',
      'eleves': 30,
    },
    {
      'nom': '1ère année Sciences',
      'niveau': '1ère année',
      'specialite': 'Sciences',
      'eleves': 32,
    },
    {
      'nom': '2ème année Sciences',
      'niveau': '2ème année',
      'specialite': 'Sciences',
      'eleves': 27,
    },
    {
      'nom': '3ème année Informatique',
      'niveau': '3ème année',
      'specialite': 'Informatique',
      'eleves': 24,
    },
    {
      'nom': '4ème année Sciences',
      'niveau': '4ème année',
      'specialite': 'Sciences',
      'eleves': 22,
    },
  ];

  List<Map<String, dynamic>> get _classesFiltrees {
    final recherche = _rechercheController.text.toLowerCase();

    return _classes.where((classe) {
      return classe['nom'].toString().toLowerCase().contains(recherche) ||
          classe['niveau'].toString().toLowerCase().contains(recherche) ||
          classe['specialite'].toString().toLowerCase().contains(recherche);
    }).toList();
  }

  int get _totalEleves {
    return _classes.fold(
      0,
      (total, classe) => total + (classe['eleves'] as int),
    );
  }

  void _ajouterClasse() {
    final nomController = TextEditingController();
    final niveauController = TextEditingController();
    final specialiteController = TextEditingController();
    final elevesController = TextEditingController(text: '25');

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Ajouter une classe'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom de la classe',
                    hintText: 'Ex : 1ère année A',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: niveauController,
                  decoration: const InputDecoration(
                    labelText: 'Niveau',
                    hintText: 'Ex : 1ère année',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: specialiteController,
                  decoration: const InputDecoration(
                    labelText: 'Spécialité',
                    hintText: 'Ex : Sciences',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: elevesController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Nombre d’élèves',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                final nom = nomController.text.trim();
                final niveau = niveauController.text.trim();
                final specialite = specialiteController.text.trim();
                final eleves = int.tryParse(elevesController.text.trim());

                if (nom.isEmpty ||
                    niveau.isEmpty ||
                    specialite.isEmpty ||
                    eleves == null ||
                    eleves < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Veuillez remplir correctement les champs.',
                      ),
                    ),
                  );
                  return;
                }

                setState(() {
                  _classes.add({
                    'nom': nom,
                    'niveau': niveau,
                    'specialite': specialite,
                    'eleves': eleves,
                  });
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Classe ajoutée avec succès.')),
                );
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    ).then((_) {
      nomController.dispose();
      niveauController.dispose();
      specialiteController.dispose();
      elevesController.dispose();
    });
  }

  void _supprimerClasse(int index) {
    final classe = _classes[index];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer la classe'),
          content: Text('Voulez-vous vraiment supprimer ${classe['nom']} ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _classes.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Classe supprimée.')),
                );
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final classesFiltrees = _classesFiltrees;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Gestion des classes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterClasse,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter une classe'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _carteStatistique(
                      'Total classes',
                      _classes.length.toString(),
                      Icons.class_,
                      Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _carteStatistique(
                      'Total élèves',
                      _totalEleves.toString(),
                      Icons.people,
                      Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _rechercheController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Rechercher une classe...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _rechercheController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _rechercheController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: classesFiltrees.isEmpty
                  ? const Center(child: Text('Aucune classe trouvée.'))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                      itemCount: classesFiltrees.length,
                      itemBuilder: (context, index) {
                        final classe = classesFiltrees[index];
                        final originalIndex = _classes.indexOf(classe);

                        return Card(
                          color: Colors.white,
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),
                            leading: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(
                                  alpha: 0.1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.school,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            title: Text(
                              classe['nom'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Niveau : ${classe['niveau']}'),
                                  Text('Spécialité : ${classe['specialite']}'),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.people,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        '${classe['eleves']} élèves',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            trailing: IconButton(
                              tooltip: 'Supprimer',
                              onPressed: () {
                                _supprimerClasse(originalIndex);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _carteStatistique(
    String titre,
    String valeur,
    IconData icone,
    Color couleur,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: couleur, size: 25),
          const SizedBox(height: 10),
          Text(
            valeur,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 3),
          Text(titre, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
