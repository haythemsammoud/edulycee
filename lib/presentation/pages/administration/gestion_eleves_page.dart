import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionElevesPage extends StatefulWidget {
  const GestionElevesPage({super.key});

  @override
  State<GestionElevesPage> createState() => _GestionElevesPageState();
}

class _GestionElevesPageState extends State<GestionElevesPage> {
  final TextEditingController _rechercheController = TextEditingController();

  final List<_EleveAdmin> _eleves = [
    _EleveAdmin(
      nom: 'Ahmed Ben Ali',
      matricule: 'ELV001',
      classe: '3ème Sciences',
      statut: 'Actif',
    ),
    _EleveAdmin(
      nom: 'Mariem Trabelsi',
      matricule: 'ELV002',
      classe: '2ème Lettres',
      statut: 'Actif',
    ),
    _EleveAdmin(
      nom: 'Youssef Mansouri',
      matricule: 'ELV003',
      classe: '4ème Mathématiques',
      statut: 'Actif',
    ),
    _EleveAdmin(
      nom: 'Sarra Ben Salah',
      matricule: 'ELV004',
      classe: '1ère Sciences',
      statut: 'Actif',
    ),
    _EleveAdmin(
      nom: 'Amine Gharbi',
      matricule: 'ELV005',
      classe: '3ème Informatique',
      statut: 'Inactif',
    ),
  ];

  String _recherche = '';

  List<_EleveAdmin> get _elevesFiltres {
    if (_recherche.isEmpty) {
      return _eleves;
    }

    return _eleves.where((eleve) {
      return eleve.nom.toLowerCase().contains(_recherche) ||
          eleve.matricule.toLowerCase().contains(_recherche) ||
          eleve.classe.toLowerCase().contains(_recherche);
    }).toList();
  }

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  Future<void> _ajouterEleve() async {
    final nomController = TextEditingController();
    final classeController = TextEditingController();

    final nouvelEleve = await showDialog<_EleveAdmin>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Ajouter un élève'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom complet',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: classeController,
                decoration: const InputDecoration(
                  labelText: 'Classe',
                  prefixIcon: Icon(Icons.class_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                final nom = nomController.text.trim();
                final classe = classeController.text.trim();

                if (nom.isEmpty || classe.isEmpty) {
                  return;
                }

                Navigator.pop(
                  dialogContext,
                  _EleveAdmin(
                    nom: nom,
                    matricule:
                        'ELV${(_eleves.length + 1).toString().padLeft(3, '0')}',
                    classe: classe,
                    statut: 'Actif',
                  ),
                );
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );

    nomController.dispose();
    classeController.dispose();

    if (nouvelEleve != null) {
      setState(() {
        _eleves.add(nouvelEleve);
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Élève ajouté avec succès.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final elevesActifs = _eleves
        .where((eleve) => eleve.statut == 'Actif')
        .length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        title: const Text(
          'Gestion des élèves',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Liste des élèves',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Consultez et gérez les élèves de votre établissement.',
                style: TextStyle(fontSize: 14, color: Colors.blueGrey),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _StatEleveCard(
                      titre: 'Total élèves',
                      valeur: '${_eleves.length}',
                      icone: Icons.school_outlined,
                      couleur: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatEleveCard(
                      titre: 'Élèves actifs',
                      valeur: '$elevesActifs',
                      icone: Icons.check_circle_outline,
                      couleur: const Color(0xFF16A34A),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _ajouterEleve,
                  icon: const Icon(Icons.person_add_alt_1),
                  label: const Text('Ajouter un élève'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _rechercheController,
                onChanged: (valeur) {
                  setState(() {
                    _recherche = valeur.trim().toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Rechercher un élève...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _recherche.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _rechercheController.clear();
                            setState(() {
                              _recherche = '';
                            });
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE5EAF2)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE5EAF2)),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tous les élèves',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  Text(
                    '${_elevesFiltres.length} résultat(s)',
                    style: const TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              if (_elevesFiltres.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.search_off, size: 40, color: Colors.blueGrey),
                      SizedBox(height: 10),
                      Text('Aucun élève trouvé.'),
                    ],
                  ),
                )
              else
                ..._elevesFiltres.map((eleve) => _EleveCard(eleve: eleve)),

              const SizedBox(height: 16),

              const Text(
                'Les informations affichées sont des données de démonstration.',
                style: TextStyle(fontSize: 12, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EleveAdmin {
  final String nom;
  final String matricule;
  final String classe;
  final String statut;

  const _EleveAdmin({
    required this.nom,
    required this.matricule,
    required this.classe,
    required this.statut,
  });
}

class _StatEleveCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _StatEleveCard({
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
          Icon(icone, color: couleur, size: 25),
          const SizedBox(height: 10),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}

class _EleveCard extends StatelessWidget {
  final _EleveAdmin eleve;

  const _EleveCard({required this.eleve});

  @override
  Widget build(BuildContext context) {
    final estActif = eleve.statut == 'Actif';

    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE5EAF2)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.12),
          child: const Icon(Icons.person_outline, color: AppTheme.primaryColor),
        ),
        title: Text(
          eleve.nom,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textColor,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${eleve.matricule} • ${eleve.classe}',
            style: const TextStyle(fontSize: 12),
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            color: estActif ? const Color(0xFFE8F7EE) : const Color(0xFFFFEEEE),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            eleve.statut,
            style: TextStyle(
              color: estActif
                  ? const Color(0xFF16A34A)
                  : const Color(0xFFDC2626),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
