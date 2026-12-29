import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionMatieresPage extends StatefulWidget {
  const GestionMatieresPage({super.key});

  @override
  State<GestionMatieresPage> createState() => _GestionMatieresPageState();
}

class _GestionMatieresPageState extends State<GestionMatieresPage> {
  final TextEditingController _rechercheController = TextEditingController();

  final List<Map<String, dynamic>> _matieres = [
    {'nom': 'Mathématiques', 'coefficient': 4, 'enseignant': 'M. Ahmed'},
    {'nom': 'Physique', 'coefficient': 3, 'enseignant': 'Mme Salma'},
    {'nom': 'Sciences naturelles', 'coefficient': 3, 'enseignant': 'M. Karim'},
    {'nom': 'Français', 'coefficient': 2, 'enseignant': 'Mme Amira'},
    {'nom': 'Anglais', 'coefficient': 2, 'enseignant': 'M. Youssef'},
    {'nom': 'Arabe', 'coefficient': 2, 'enseignant': 'Mme Nadia'},
    {'nom': 'Informatique', 'coefficient': 2, 'enseignant': 'M. Sami'},
    {'nom': 'Histoire-Géographie', 'coefficient': 1, 'enseignant': 'Mme Leila'},
    {'nom': 'Éducation physique', 'coefficient': 1, 'enseignant': 'M. Ali'},
    {'nom': 'Philosophie', 'coefficient': 2, 'enseignant': 'Mme Rania'},
    {'nom': 'Éducation islamique', 'coefficient': 1, 'enseignant': 'M. Hatem'},
    {'nom': 'Technologie', 'coefficient': 2, 'enseignant': 'Mme Ines'},
  ];

  List<Map<String, dynamic>> get _matieresFiltrees {
    final recherche = _rechercheController.text.toLowerCase();

    return _matieres.where((matiere) {
      return matiere['nom'].toString().toLowerCase().contains(recherche) ||
          matiere['enseignant'].toString().toLowerCase().contains(recherche);
    }).toList();
  }

  void _ajouterMatiere() {
    final nomController = TextEditingController();
    final coefficientController = TextEditingController(text: '2');
    final enseignantController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Ajouter une matière'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom de la matière',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: coefficientController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Coefficient'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: enseignantController,
                  decoration: const InputDecoration(
                    labelText: 'Enseignant responsable',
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
                final enseignant = enseignantController.text.trim();
                final coefficient = int.tryParse(
                  coefficientController.text.trim(),
                );

                if (nom.isEmpty ||
                    enseignant.isEmpty ||
                    coefficient == null ||
                    coefficient <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Veuillez remplir correctement les champs.',
                      ),
                    ),
                  );
                  return;
                }

                if (_matieres.any(
                  (matiere) =>
                      matiere['nom'].toString().toLowerCase() ==
                      nom.toLowerCase(),
                )) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cette matière existe déjà.')),
                  );
                  return;
                }

                setState(() {
                  _matieres.add({
                    'nom': nom,
                    'coefficient': coefficient,
                    'enseignant': enseignant,
                  });
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Matière ajoutée avec succès.')),
                );
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    ).then((_) {
      nomController.dispose();
      coefficientController.dispose();
      enseignantController.dispose();
    });
  }

  void _modifierMatiere(int index) {
    final matiere = _matieres[index];
    final nomController = TextEditingController(text: matiere['nom']);
    final coefficientController = TextEditingController(
      text: matiere['coefficient'].toString(),
    );
    final enseignantController = TextEditingController(
      text: matiere['enseignant'],
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Modifier la matière'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom de la matière',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: coefficientController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Coefficient'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: enseignantController,
                  decoration: const InputDecoration(
                    labelText: 'Enseignant responsable',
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
                final enseignant = enseignantController.text.trim();
                final coefficient = int.tryParse(
                  coefficientController.text.trim(),
                );

                if (nom.isEmpty ||
                    enseignant.isEmpty ||
                    coefficient == null ||
                    coefficient <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Veuillez remplir correctement les champs.',
                      ),
                    ),
                  );
                  return;
                }

                final existe = _matieres.asMap().entries.any(
                  (entry) =>
                      entry.key != index &&
                      entry.value['nom'].toString().toLowerCase() ==
                          nom.toLowerCase(),
                );

                if (existe) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cette matière existe déjà.')),
                  );
                  return;
                }

                setState(() {
                  _matieres[index] = {
                    'nom': nom,
                    'coefficient': coefficient,
                    'enseignant': enseignant,
                  };
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Matière modifiée avec succès.'),
                  ),
                );
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    ).then((_) {
      nomController.dispose();
      coefficientController.dispose();
      enseignantController.dispose();
    });
  }

  void _supprimerMatiere(int index) {
    final nom = _matieres[index]['nom'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer la matière'),
          content: Text('Voulez-vous vraiment supprimer $nom ?'),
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
                  _matieres.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Matière supprimée.')),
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
    final matieresFiltrees = _matieresFiltrees;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Gestion des matières',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterMatiere,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter une matière'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.menu_book_outlined,
                        color: Color(0xFF8B5CF6),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _matieres.length.toString(),
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textColor,
                          ),
                        ),
                        const Text(
                          'Matières enregistrées',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _rechercheController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Rechercher une matière...',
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
              child: matieresFiltrees.isEmpty
                  ? const Center(child: Text('Aucune matière trouvée.'))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                      itemCount: matieresFiltrees.length,
                      itemBuilder: (context, index) {
                        final matiere = matieresFiltrees[index];
                        final originalIndex = _matieres.indexOf(matiere);

                        return Card(
                          color: Colors.white,
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            leading: Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF8B5CF6,
                                ).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.menu_book_outlined,
                                color: Color(0xFF8B5CF6),
                              ),
                            ),
                            title: Text(
                              matiere['nom'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Coefficient : ${matiere['coefficient']}',
                                  ),
                                  Text('Enseignant : ${matiere['enseignant']}'),
                                ],
                              ),
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'modifier') {
                                  _modifierMatiere(originalIndex);
                                } else if (value == 'supprimer') {
                                  _supprimerMatiere(originalIndex);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'modifier',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit_outlined, size: 20),
                                      SizedBox(width: 8),
                                      Text('Modifier'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'supprimer',
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text('Supprimer'),
                                    ],
                                  ),
                                ),
                              ],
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
}
