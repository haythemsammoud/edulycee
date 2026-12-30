import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class SuiviIncidentsPage extends StatefulWidget {
  const SuiviIncidentsPage({super.key});

  @override
  State<SuiviIncidentsPage> createState() => _SuiviIncidentsPageState();
}

class _SuiviIncidentsPageState extends State<SuiviIncidentsPage> {
  final TextEditingController _rechercheController = TextEditingController();

  String _filtre = 'Tous';

  final List<Map<String, String>> _incidents = [
    {
      'nom': 'Ahmed Ben Ali',
      'classe': '3ème année secondaire',
      'date': '29/12/2026',
      'type': 'Discipline',
      'description': 'Comportement perturbateur en classe.',
      'statut': 'En cours',
    },
    {
      'nom': 'Sarra Trabelsi',
      'classe': '2ème année secondaire',
      'date': '28/12/2026',
      'type': 'Conflit',
      'description': 'Désaccord entre deux élèves.',
      'statut': 'Résolu',
    },
    {
      'nom': 'Youssef Mansouri',
      'classe': '1ère année secondaire',
      'date': '27/12/2026',
      'type': 'Matériel',
      'description': 'Dégradation du matériel scolaire.',
      'statut': 'En attente',
    },
    {
      'nom': 'Mariem Ben Salah',
      'classe': '3ème année secondaire',
      'date': '26/12/2026',
      'type': 'Discipline',
      'description': 'Non-respect du règlement intérieur.',
      'statut': 'En cours',
    },
  ];

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  Color _couleurStatut(String statut) {
    switch (statut) {
      case 'Résolu':
        return const Color(0xFF16A34A);
      case 'En cours':
        return const Color(0xFF2563EB);
      default:
        return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recherche = _rechercheController.text.toLowerCase();

    final incidentsFiltres = _incidents.where((incident) {
      final correspondRecherche =
          incident['nom']!.toLowerCase().contains(recherche) ||
          incident['classe']!.toLowerCase().contains(recherche) ||
          incident['type']!.toLowerCase().contains(recherche);

      final correspondFiltre =
          _filtre == 'Tous' || incident['statut'] == _filtre;

      return correspondRecherche && correspondFiltre;
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        title: const Text(
          'Suivi des incidents',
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
                'Incidents scolaires',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Consultez et suivez les incidents de l’établissement.',
                style: TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 20),

              _buildStatistiques(),

              const SizedBox(height: 22),

              TextField(
                controller: _rechercheController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Rechercher un élève ou un incident...',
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
                children: ['Tous', 'En cours', 'En attente', 'Résolu'].map((
                  filtre,
                ) {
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
                }).toList(),
              ),

              const SizedBox(height: 18),

              Text(
                '${incidentsFiltres.length} incident(s)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),

              const SizedBox(height: 12),

              if (incidentsFiltres.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucun incident trouvé.'),
                  ),
                )
              else
                ...incidentsFiltres.map((incident) {
                  final couleur = _couleurStatut(incident['statut']!);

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
                                backgroundColor: const Color(
                                  0xFFDC2626,
                                ).withValues(alpha: 0.12),
                                child: const Icon(
                                  Icons.warning_amber_outlined,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      incident['nom']!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.textColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      incident['classe']!,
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
                            'Date : ${incident['date']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.category_outlined,
                            'Type : ${incident['type']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.description_outlined,
                            incident['description']!,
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
                              incident['statut']!,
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
          child: _StatistiqueIncident(
            titre: 'Total',
            valeur: '${_incidents.length}',
            couleur: AppTheme.primaryColor,
            icone: Icons.warning_amber_outlined,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueIncident(
            titre: 'En cours',
            valeur:
                '${_incidents.where((i) => i['statut'] == 'En cours').length}',
            couleur: const Color(0xFF2563EB),
            icone: Icons.pending_actions,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueIncident(
            titre: 'Résolus',
            valeur:
                '${_incidents.where((i) => i['statut'] == 'Résolu').length}',
            couleur: const Color(0xFF16A34A),
            icone: Icons.check_circle_outline,
          ),
        ),
      ],
    );
  }

  Widget _ligneInformation(IconData icone, String texte) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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

class _StatistiqueIncident extends StatelessWidget {
  final String titre;
  final String valeur;
  final Color couleur;
  final IconData icone;

  const _StatistiqueIncident({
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
