import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class GestionRetardsPage extends StatefulWidget {
  const GestionRetardsPage({super.key});

  @override
  State<GestionRetardsPage> createState() => _GestionRetardsPageState();
}

class _GestionRetardsPageState extends State<GestionRetardsPage> {
  final TextEditingController _rechercheController = TextEditingController();

  String _filtre = 'Tous';

  final List<Map<String, String>> _retards = [
    {
      'nom': 'Ahmed Ben Ali',
      'classe': '3ème année secondaire',
      'date': '29/12/2026',
      'heure': '08:20',
      'duree': '20 minutes',
      'motif': 'Transport',
      'statut': 'Justifié',
    },
    {
      'nom': 'Sarra Trabelsi',
      'classe': '2ème année secondaire',
      'date': '29/12/2026',
      'heure': '08:35',
      'duree': '35 minutes',
      'motif': 'Non communiqué',
      'statut': 'Non justifié',
    },
    {
      'nom': 'Youssef Mansouri',
      'classe': '1ère année secondaire',
      'date': '28/12/2026',
      'heure': '08:15',
      'duree': '15 minutes',
      'motif': 'En attente de confirmation',
      'statut': 'En attente',
    },
    {
      'nom': 'Mariem Ben Salah',
      'classe': '3ème année secondaire',
      'date': '27/12/2026',
      'heure': '08:10',
      'duree': '10 minutes',
      'motif': 'Rendez-vous médical',
      'statut': 'Justifié',
    },
  ];

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  Color _couleurStatut(String statut) {
    switch (statut) {
      case 'Justifié':
        return const Color(0xFF16A34A);
      case 'Non justifié':
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recherche = _rechercheController.text.toLowerCase();

    final retardsFiltres = _retards.where((retard) {
      final correspondRecherche =
          retard['nom']!.toLowerCase().contains(recherche) ||
          retard['classe']!.toLowerCase().contains(recherche);

      final correspondFiltre = _filtre == 'Tous' || retard['statut'] == _filtre;

      return correspondRecherche && correspondFiltre;
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        title: const Text(
          'Gestion des retards',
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
                'Suivi des retards',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Consultez les retards et leur situation.',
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
                children: ['Tous', 'Justifié', 'Non justifié', 'En attente']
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
                '${retardsFiltres.length} retard(s)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),

              const SizedBox(height: 12),

              if (retardsFiltres.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucun retard trouvé.'),
                  ),
                )
              else
                ...retardsFiltres.map((retard) {
                  final couleur = _couleurStatut(retard['statut']!);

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
                                      retard['nom']!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.textColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      retard['classe']!,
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
                            'Date : ${retard['date']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.access_time,
                            'Heure : ${retard['heure']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.timer_outlined,
                            'Durée : ${retard['duree']}',
                          ),
                          const SizedBox(height: 8),
                          _ligneInformation(
                            Icons.info_outline,
                            'Motif : ${retard['motif']}',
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
                              retard['statut']!,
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
          child: _StatistiqueRetard(
            titre: 'Total',
            valeur: '${_retards.length}',
            couleur: AppTheme.primaryColor,
            icone: Icons.access_time,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueRetard(
            titre: 'Justifiés',
            valeur:
                '${_retards.where((r) => r['statut'] == 'Justifié').length}',
            couleur: const Color(0xFF16A34A),
            icone: Icons.check_circle_outline,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatistiqueRetard(
            titre: 'Non justifiés',
            valeur:
                '${_retards.where((r) => r['statut'] == 'Non justifié').length}',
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

class _StatistiqueRetard extends StatelessWidget {
  final String titre;
  final String valeur;
  final Color couleur;
  final IconData icone;

  const _StatistiqueRetard({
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
