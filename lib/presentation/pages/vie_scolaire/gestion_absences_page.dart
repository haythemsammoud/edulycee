import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionAbsencesPage extends StatefulWidget {
  const GestionAbsencesPage({super.key});

  @override
  State<GestionAbsencesPage> createState() => _GestionAbsencesPageState();
}

class _GestionAbsencesPageState extends State<GestionAbsencesPage> {
  final TextEditingController _rechercheController = TextEditingController();

  String _filtre = 'Toutes';

  final List<Map<String, String>> _absences = [
    {
      'nom': 'Ahmed Ben Ali',
      'classe': '3ème année secondaire',
      'date': '29/12/2026',
      'motif': 'Maladie',
      'statut': 'Justifiée',
    },
    {
      'nom': 'Sarra Trabelsi',
      'classe': '2ème année secondaire',
      'date': '29/12/2026',
      'motif': 'Non communiqué',
      'statut': 'Non justifiée',
    },
    {
      'nom': 'Youssef Mansouri',
      'classe': '1ère année secondaire',
      'date': '28/12/2026',
      'motif': 'En attente de justificatif',
      'statut': 'En attente',
    },
    {
      'nom': 'Mariem Ben Salah',
      'classe': '3ème année secondaire',
      'date': '27/12/2026',
      'motif': 'Rendez-vous médical',
      'statut': 'Justifiée',
    },
  ];

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  Color _couleurStatut(String statut) {
    switch (statut) {
      case 'Justifiée':
        return const Color(0xFF16A34A);
      case 'Non justifiée':
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recherche = _rechercheController.text.toLowerCase();

    final absencesFiltrees = _absences.where((absence) {
      final correspondRecherche =
          absence['nom']!.toLowerCase().contains(recherche) ||
          absence['classe']!.toLowerCase().contains(recherche);

      final correspondFiltre =
          _filtre == 'Toutes' || absence['statut'] == _filtre;

      return correspondRecherche && correspondFiltre;
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        title: const Text(
          'Gestion des absences',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Suivi des absences',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Consultez les absences des élèves et leur situation.',
                style: TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 20),

              _buildStatistiques(),

              const SizedBox(height: 22),

              TextField(
                controller: _rechercheController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Rechercher un élève...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Filtrer par statut',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 10),

              Wrap(
                spacing: 8,
                children: ['Toutes', 'Justifiée', 'Non justifiée', 'En attente']
                    .map((filtre) {
                      return ChoiceChip(
                        label: Text(filtre),
                        selected: _filtre == filtre,
                        onSelected: (_) {
                          setState(() {
                            _filtre = filtre;
                          });
                        },
                        selectedColor: AppTheme.primaryColor.withValues(
                          alpha: 0.15,
                        ),
                      );
                    })
                    .toList(),
              ),

              const SizedBox(height: 18),

              Text(
                '${absencesFiltrees.length} absence(s)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),

              const SizedBox(height: 12),

              if (absencesFiltrees.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucune absence trouvée.'),
                  ),
                )
              else
                ...absencesFiltrees.map((absence) {
                  final couleur = _couleurStatut(absence['statut']!);

                  return Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xFFE5EAF2)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: AppTheme.primaryColor
                                    .withValues(alpha: 0.12),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      absence['nom']!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.textColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      absence['classe']!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.blueGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          _ligneInformation(
                            Icons.calendar_today_outlined,
                            'Date : ${absence['date']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.info_outline,
                            'Motif : ${absence['motif']}',
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: couleur.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              absence['statut']!,
                              style: TextStyle(
                                color: couleur,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatistiques() {
    return Row(
      children: [
        Expanded(
          child: _StatistiqueAbsence(
            titre: 'Total',
            valeur: '${_absences.length}',
            couleur: AppTheme.primaryColor,
            icone: Icons.event_busy_outlined,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueAbsence(
            titre: 'Justifiées',
            valeur:
                '${_absences.where((a) => a['statut'] == 'Justifiée').length}',
            couleur: const Color(0xFF16A34A),
            icone: Icons.check_circle_outline,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueAbsence(
            titre: 'Non justifiées',
            valeur:
                '${_absences.where((a) => a['statut'] == 'Non justifiée').length}',
            couleur: const Color(0xFFDC2626),
            icone: Icons.cancel_outlined,
          ),
        ),
      ],
    );
  }

  Widget _ligneInformation(IconData icone, String texte) {
    return Row(
      children: [
        Icon(icone, size: 17, color: Colors.blueGrey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texte,
            style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
          ),
        ),
      ],
    );
  }
}

class _StatistiqueAbsence extends StatelessWidget {
  final String titre;
  final String valeur;
  final Color couleur;
  final IconData icone;

  const _StatistiqueAbsence({
    required this.titre,
    required this.valeur,
    required this.couleur,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: couleur, size: 21),
          const SizedBox(height: 10),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
