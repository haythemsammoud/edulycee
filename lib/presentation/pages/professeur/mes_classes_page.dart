import 'package:material_ui/material_ui.dart';

import '../../../data/models/classe_model.dart';
import '../../themes/app_theme.dart';

class MesClassesPage extends StatelessWidget {
  const MesClassesPage({super.key});

  static final List<ClasseModel> _classes = [
    const ClasseModel(
      id: 'classe-1',
      nom: '3ème année secondaire',
      niveau: '3ème année',
      section: 'A',
      anneeScolaire: '2026 - 2027',
      professeurPrincipalId: 'professeur-demo',
      elevesIds: [
        'eleve-01',
        'eleve-02',
        'eleve-03',
        'eleve-04',
        'eleve-05',
        'eleve-06',
        'eleve-07',
        'eleve-08',
        'eleve-09',
        'eleve-10',
      ],
    ),
    const ClasseModel(
      id: 'classe-2',
      nom: '2ème année secondaire',
      niveau: '2ème année',
      section: 'B',
      anneeScolaire: '2026 - 2027',
      professeurPrincipalId: 'professeur-demo',
      elevesIds: [
        'eleve-11',
        'eleve-12',
        'eleve-13',
        'eleve-14',
        'eleve-15',
        'eleve-16',
        'eleve-17',
        'eleve-18',
      ],
    ),
    const ClasseModel(
      id: 'classe-3',
      nom: '4ème année secondaire',
      niveau: '4ème année',
      section: 'Sciences',
      anneeScolaire: '2026 - 2027',
      professeurPrincipalId: 'professeur-demo',
      elevesIds: [
        'eleve-19',
        'eleve-20',
        'eleve-21',
        'eleve-22',
        'eleve-23',
        'eleve-24',
        'eleve-25',
        'eleve-26',
        'eleve-27',
        'eleve-28',
      ],
    ),
  ];

  int get _totalEleves {
    return _classes.fold<int>(
      0,
      (total, classe) => total + classe.elevesIds.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Mes classes',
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
            _buildResume(),
            const SizedBox(height: 26),
            const Text(
              'Classes attribuées',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 14),
            ..._classes.map(
              (classe) => _ClasseCard(
                classe: classe,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailClassePage(classe: classe),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _buildInformation(),
          ],
        ),
      ),
    );
  }

  Widget _buildResume() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF8B5CF6),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mon espace classes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Consultez vos classes et leurs informations.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              const Icon(Icons.class_outlined, color: Colors.white, size: 30),
              const SizedBox(height: 5),
              Text(
                '${_classes.length} classes',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppTheme.primaryColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Ces données sont des exemples de démonstration : '
              '$_totalEleves élèves répartis dans '
              '${_classes.length} classes. '
              'Les données réelles seront récupérées depuis Firebase.',
              style: const TextStyle(fontSize: 12, color: AppTheme.textColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClasseCard extends StatelessWidget {
  final ClasseModel classe;
  final VoidCallback onTap;

  const _ClasseCard({required this.classe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE9FE),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.class_outlined,
                  color: Color(0xFF8B5CF6),
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      classe.nom,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Section ${classe.section}',
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.groups_outlined,
                          size: 15,
                          color: Colors.blueGrey,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${classe.elevesIds.length} élèves',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailClassePage extends StatelessWidget {
  final ClasseModel classe;

  const DetailClassePage({super.key, required this.classe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Détails de la classe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF8B5CF6),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.class_outlined,
                    color: Colors.white,
                    size: 45,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    classe.nom,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Section ${classe.section}',
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _DetailInfoTile(
              titre: 'Niveau',
              valeur: classe.niveau,
              icone: Icons.school_outlined,
            ),
            _DetailInfoTile(
              titre: 'Section',
              valeur: classe.section,
              icone: Icons.category_outlined,
            ),
            _DetailInfoTile(
              titre: 'Année scolaire',
              valeur: classe.anneeScolaire,
              icone: Icons.calendar_today_outlined,
            ),
            _DetailInfoTile(
              titre: 'Nombre d’élèves',
              valeur: '${classe.elevesIds.length} élèves',
              icone: Icons.groups_outlined,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailInfoTile extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;

  const _DetailInfoTile({
    required this.titre,
    required this.valeur,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icone, color: const Color(0xFF8B5CF6)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              titre,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Text(
            valeur,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
