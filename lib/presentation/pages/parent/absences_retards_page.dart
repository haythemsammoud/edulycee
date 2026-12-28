import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class AbsencesRetardsPage extends StatefulWidget {
  const AbsencesRetardsPage({super.key});

  @override
  State<AbsencesRetardsPage> createState() => _AbsencesRetardsPageState();
}

class _AbsencesRetardsPageState extends State<AbsencesRetardsPage> {
  String _filtre = 'Tout';

  static const List<_IncidentScolaire> _incidents = [
    _IncidentScolaire(
      date: '12 décembre 2026',
      matiere: 'Mathématiques',
      horaire: '08:00 - 09:00',
      motif: 'Raison personnelle',
      type: 'Absence',
      justifie: true,
    ),
    _IncidentScolaire(
      date: '18 décembre 2026',
      matiere: 'Physique',
      horaire: '09:00 - 10:00',
      motif: 'Aucun justificatif fourni',
      type: 'Absence',
      justifie: false,
    ),
    _IncidentScolaire(
      date: '21 décembre 2026',
      matiere: 'Français',
      horaire: '10:00 - 10:15',
      motif: 'Arrivée après le début du cours',
      type: 'Retard',
      justifie: false,
    ),
  ];

  List<_IncidentScolaire> get _incidentsFiltres {
    if (_filtre == 'Tout') return _incidents;

    return _incidents.where((incident) => incident.type == _filtre).toList();
  }

  @override
  Widget build(BuildContext context) {
    final absences = _incidents
        .where((incident) => incident.type == 'Absence')
        .toList();

    final retards = _incidents
        .where((incident) => incident.type == 'Retard')
        .toList();

    final justifiees = absences.where((incident) => incident.justifie).length;

    final nonJustifiees = absences.length - justifiees;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
        title: const Text(
          'Absences et retards',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _construireBanniere(),
              const SizedBox(height: 22),

              const Text(
                'Résumé de présence',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Absences',
                      valeur: '${absences.length}',
                      icone: Icons.event_busy_outlined,
                      couleur: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Retards',
                      valeur: '${retards.length}',
                      icone: Icons.schedule_outlined,
                      couleur: const Color(0xFFF59E0B),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: _StatistiqueCard(
                      titre: 'Non justifiées',
                      valeur: '$nonJustifiees',
                      icone: Icons.warning_amber_outlined,
                      couleur: const Color(0xFFE67E22),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Historique',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Consultez les absences et les retards de votre enfant.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 13),
              ),
              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                children: ['Tout', 'Absence', 'Retard'].map((filtre) {
                  final selectionne = _filtre == filtre;

                  return ChoiceChip(
                    label: Text(filtre == 'Tout' ? 'Tout' : '${filtre}s'),
                    selected: selectionne,
                    selectedColor: AppTheme.primaryColor,
                    backgroundColor: Colors.white,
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
              ),

              const SizedBox(height: 16),

              if (_incidentsFiltres.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Aucun événement à afficher.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                )
              else
                ..._incidentsFiltres.map(
                  (incident) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _IncidentCard(incident: incident),
                  ),
                ),

              const SizedBox(height: 8),
              _construireInformation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construireBanniere() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.event_available_outlined, color: Colors.white, size: 30),
          SizedBox(height: 12),
          Text(
            'Suivi de la présence de votre enfant',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Consultez son historique d’absences et de retards.',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _construireInformation() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppTheme.primaryColor),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Ces informations sont des données de démonstration. '
              'Les données réelles seront récupérées depuis Firebase '
              'lors de son intégration.',
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IncidentScolaire {
  final String date;
  final String matiere;
  final String horaire;
  final String motif;
  final String type;
  final bool justifie;

  const _IncidentScolaire({
    required this.date,
    required this.matiere,
    required this.horaire,
    required this.motif,
    required this.type,
    required this.justifie,
  });
}

class _StatistiqueCard extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;

  const _StatistiqueCard({
    required this.titre,
    required this.valeur,
    required this.icone,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Column(
        children: [
          Icon(icone, color: couleur, size: 23),
          const SizedBox(height: 10),
          Text(
            valeur,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.blueGrey, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _IncidentCard extends StatelessWidget {
  final _IncidentScolaire incident;

  const _IncidentCard({required this.incident});

  @override
  Widget build(BuildContext context) {
    final estRetard = incident.type == 'Retard';

    final couleur = estRetard
        ? const Color(0xFFF59E0B)
        : incident.justifie
        ? const Color(0xFF16845B)
        : const Color(0xFFE67E22);

    final statut = estRetard
        ? 'Retard'
        : incident.justifie
        ? 'Absence justifiée'
        : 'Absence non justifiée';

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
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: couleur.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  estRetard
                      ? Icons.schedule_outlined
                      : Icons.event_busy_outlined,
                  color: couleur,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      incident.matiere,
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      incident.date,
                      style: const TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.blueGrey),
              const SizedBox(width: 6),
              Text(
                incident.horaire,
                style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            incident.motif,
            style: const TextStyle(color: AppTheme.textColor, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: couleur.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              statut,
              style: TextStyle(
                color: couleur,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
