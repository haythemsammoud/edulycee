import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionEnseignantsPage extends StatefulWidget {
  const GestionEnseignantsPage({super.key});

  @override
  State<GestionEnseignantsPage> createState() => _GestionEnseignantsPageState();
}

class _GestionEnseignantsPageState extends State<GestionEnseignantsPage> {
  final TextEditingController _rechercheController = TextEditingController();

  final List<Map<String, dynamic>> _enseignants = [
    {
      'nom': 'Ahmed Ben Ali',
      'matricule': 'ENS001',
      'matiere': 'MathÃ©matiques',
      'actif': true,
    },
    {
      'nom': 'Sonia Trabelsi',
      'matricule': 'ENS002',
      'matiere': 'FranÃ§ais',
      'actif': true,
    },
    {
      'nom': 'Mohamed Mansouri',
      'matricule': 'ENS003',
      'matiere': 'Physique',
      'actif': true,
    },
    {
      'nom': 'Amira Khelifi',
      'matricule': 'ENS004',
      'matiere': 'Anglais',
      'actif': false,
    },
    {
      'nom': 'Youssef Gharbi',
      'matricule': 'ENS005',
      'matiere': 'Informatique',
      'actif': true,
    },
  ];

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _enseignantsFiltres {
    final recherche = _rechercheController.text.toLowerCase();

    return _enseignants.where((enseignant) {
      return enseignant['nom'].toLowerCase().contains(recherche) ||
          enseignant['matricule'].toLowerCase().contains(recherche) ||
          enseignant['matiere'].toLowerCase().contains(recherche);
    }).toList();
  }

  void _ajouterEnseignant() {
    final nomController = TextEditingController();
    final matriculeController = TextEditingController();
    final matiereController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Ajouter un enseignant'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom complet',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: matriculeController,
                  decoration: const InputDecoration(
                    labelText: 'Matricule',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: matiereController,
                  decoration: const InputDecoration(
                    labelText: 'MatiÃ¨re enseignÃ©e',
                    border: OutlineInputBorder(),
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
                final matricule = matriculeController.text.trim();
                final matiere = matiereController.text.trim();

                if (nom.isEmpty || matricule.isEmpty || matiere.isEmpty) {
                  return;
                }

                setState(() {
                  _enseignants.add({
                    'nom': nom,
                    'matricule': matricule,
                    'matiere': matiere,
                    'actif': true,
                  });
                });

                nomController.dispose();
                matriculeController.dispose();
                matiereController.dispose();
                Navigator.pop(dialogContext);
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    ).then((_) {
      nomController.dispose();
      matriculeController.dispose();
      matiereController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final actifs = _enseignants.where((e) => e['actif'] == true).length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Gestion des enseignants'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterEnseignant,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _statistique(
                      'Total',
                      _enseignants.length.toString(),
                      Icons.people_outline,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statistique(
                      'Actifs',
                      actifs.toString(),
                      Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statistique(
                      'Inactifs',
                      (_enseignants.length - actifs).toString(),
                      Icons.person_off_outlined,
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
                  hintText: 'Rechercher un enseignant...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _enseignantsFiltres.isEmpty
                  ? const Center(child: Text('Aucun enseignant trouvÃ©.'))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                      itemCount: _enseignantsFiltres.length,
                      itemBuilder: (context, index) {
                        final enseignant = _enseignantsFiltres[index];

                        final actif = enseignant['actif'] as bool;

                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(12),
                            leading: CircleAvatar(
                              backgroundColor: AppTheme.primaryColor.withValues(
                                alpha: 0.1,
                              ),
                              child: Text(
                                enseignant['nom'][0].toUpperCase(),
                                style: const TextStyle(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              enseignant['nom'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Text(
                                '${enseignant['matricule']}\n'
                                '${enseignant['matiere']}',
                              ),
                            ),
                            isThreeLine: true,
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'statut') {
                                  setState(() {
                                    enseignant['actif'] = !actif;
                                  });
                                } else if (value == 'supprimer') {
                                  setState(() {
                                    _enseignants.removeWhere(
                                      (e) =>
                                          e['matricule'] ==
                                          enseignant['matricule'],
                                    );
                                  });
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'statut',
                                  child: Text(
                                    actif ? 'DÃ©sactiver' : 'Activer',
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'supprimer',
                                  child: Text('Supprimer'),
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

  Widget _statistique(String titre, String valeur, IconData icone) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icone, color: AppTheme.primaryColor, size: 23),
          const SizedBox(height: 8),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(titre, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
