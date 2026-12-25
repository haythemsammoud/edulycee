import 'package:material_ui/material_ui.dart';

import '../../themes/app_theme.dart';

class EmploiDuTempsPage extends StatefulWidget {
  const EmploiDuTempsPage({super.key});

  @override
  State<EmploiDuTempsPage> createState() => _EmploiDuTempsPageState();
}

class _EmploiDuTempsPageState extends State<EmploiDuTempsPage> {
  int _jourSelectionne = 0;

  static const List<String> _jours = [
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
  ];

  static const Map<int, List<_Cours>> _emploiDuTemps = {
    0: [
      _Cours(
        matiere: 'Mathématiques',
        professeur: 'M. Ahmed',
        salle: 'Salle 12',
        debut: '08:00',
        fin: '09:00',
        couleur: Color(0xFF2563EB),
        icone: Icons.calculate_outlined,
      ),
      _Cours(
        matiere: 'Physique',
        professeur: 'Mme Salma',
        salle: 'Laboratoire 2',
        debut: '09:00',
        fin: '10:00',
        couleur: Color(0xFF16A085),
        icone: Icons.science_outlined,
      ),
      _Cours(
        matiere: 'Français',
        professeur: 'M. Karim',
        salle: 'Salle 08',
        debut: '10:30',
        fin: '11:30',
        couleur: Color(0xFF8B5CF6),
        icone: Icons.menu_book_outlined,
      ),
      _Cours(
        matiere: 'Anglais',
        professeur: 'Mme Lina',
        salle: 'Salle 05',
        debut: '13:00',
        fin: '14:00',
        couleur: Color(0xFFF59E0B),
        icone: Icons.language_outlined,
      ),
    ],
    1: [
      _Cours(
        matiere: 'Informatique',
        professeur: 'M. Sami',
        salle: 'Salle informatique',
        debut: '08:00',
        fin: '10:00',
        couleur: Color(0xFF8B5CF6),
        icone: Icons.computer_outlined,
      ),
      _Cours(
        matiere: 'Mathématiques',
        professeur: 'M. Ahmed',
        salle: 'Salle 12',
        debut: '10:30',
        fin: '11:30',
        couleur: Color(0xFF2563EB),
        icone: Icons.calculate_outlined,
      ),
      _Cours(
        matiere: 'Arabe',
        professeur: 'Mme Amira',
        salle: 'Salle 04',
        debut: '13:00',
        fin: '14:00',
        couleur: Color(0xFF16A085),
        icone: Icons.menu_book_outlined,
      ),
    ],
    2: [
      _Cours(
        matiere: 'Sciences',
        professeur: 'Mme Salma',
        salle: 'Laboratoire 1',
        debut: '08:00',
        fin: '09:00',
        couleur: Color(0xFF16A085),
        icone: Icons.biotech_outlined,
      ),
      _Cours(
        matiere: 'Histoire-Géographie',
        professeur: 'M. Nabil',
        salle: 'Salle 09',
        debut: '09:00',
        fin: '10:00',
        couleur: Color(0xFFF59E0B),
        icone: Icons.public_outlined,
      ),
      _Cours(
        matiere: 'Français',
        professeur: 'M. Karim',
        salle: 'Salle 08',
        debut: '10:30',
        fin: '11:30',
        couleur: Color(0xFF8B5CF6),
        icone: Icons.menu_book_outlined,
      ),
    ],
    3: [
      _Cours(
        matiere: 'Mathématiques',
        professeur: 'M. Ahmed',
        salle: 'Salle 12',
        debut: '08:00',
        fin: '09:00',
        couleur: Color(0xFF2563EB),
        icone: Icons.calculate_outlined,
      ),
      _Cours(
        matiere: 'Anglais',
        professeur: 'Mme Lina',
        salle: 'Salle 05',
        debut: '09:00',
        fin: '10:00',
        couleur: Color(0xFFF59E0B),
        icone: Icons.language_outlined,
      ),
      _Cours(
        matiere: 'Physique',
        professeur: 'Mme Salma',
        salle: 'Laboratoire 2',
        debut: '13:00',
        fin: '14:00',
        couleur: Color(0xFF16A085),
        icone: Icons.science_outlined,
      ),
    ],
    4: [
      _Cours(
        matiere: 'Arabe',
        professeur: 'Mme Amira',
        salle: 'Salle 04',
        debut: '08:00',
        fin: '09:00',
        couleur: Color(0xFF16A085),
        icone: Icons.menu_book_outlined,
      ),
      _Cours(
        matiere: 'Informatique',
        professeur: 'M. Sami',
        salle: 'Salle informatique',
        debut: '09:00',
        fin: '11:00',
        couleur: Color(0xFF8B5CF6),
        icone: Icons.computer_outlined,
      ),
      _Cours(
        matiere: 'Éducation physique',
        professeur: 'M. Youssef',
        salle: 'Terrain sportif',
        debut: '13:00',
        fin: '14:00',
        couleur: Color(0xFFEF6C5B),
        icone: Icons.sports_soccer_outlined,
      ),
    ],
    5: [],
  };

  @override
  Widget build(BuildContext context) {
    final coursDuJour = _emploiDuTemps[_jourSelectionne] ?? [];

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Emploi du temps',
          style: TextStyle(
            color: AppTheme.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Mon planning scolaire',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Consultez vos cours de la semaine.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              const Text(
                'Choisir un jour',
                style: TextStyle(
                  color: AppTheme.textColor,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _jours.length,
                  separatorBuilder: (_, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final selectionne = _jourSelectionne == index;

                    return ChoiceChip(
                      label: Text(_jours[index]),
                      selected: selectionne,
                      selectedColor: AppTheme.primaryColor,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selectionne ? Colors.white : AppTheme.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                      side: BorderSide(
                        color: selectionne
                            ? AppTheme.primaryColor
                            : const Color(0xFFE5EAF2),
                      ),
                      onSelected: (_) {
                        setState(() {
                          _jourSelectionne = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),
              Row(
                children: [
                  const Icon(
                    Icons.event_note_outlined,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Cours du ${_jours[_jourSelectionne]}',
                    style: const TextStyle(
                      color: AppTheme.textColor,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (coursDuJour.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5EAF2)),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.event_available_outlined,
                        color: Colors.blueGrey,
                        size: 42,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Aucun cours prévu',
                        style: TextStyle(
                          color: AppTheme.textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Profitez de votre journée !',
                        style: TextStyle(color: Colors.blueGrey, fontSize: 13),
                      ),
                    ],
                  ),
                )
              else
                ...coursDuJour.map(
                  (cours) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _CoursCard(cours: cours),
                  ),
                ),
              const SizedBox(height: 12),
              Container(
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
                        'Cet emploi du temps contient des données '
                        'de démonstration. Les vrais horaires seront '
                        'récupérés depuis Firebase ultérieurement.',
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cours {
  final String matiere;
  final String professeur;
  final String salle;
  final String debut;
  final String fin;
  final Color couleur;
  final IconData icone;

  const _Cours({
    required this.matiere,
    required this.professeur,
    required this.salle,
    required this.debut,
    required this.fin,
    required this.couleur,
    required this.icone,
  });
}

class _CoursCard extends StatelessWidget {
  final _Cours cours;

  const _CoursCard({required this.cours});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 75,
            decoration: BoxDecoration(
              color: cours.couleur,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 65,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  cours.debut,
                  style: const TextStyle(
                    color: AppTheme.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  cours.fin,
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cours.matiere,
                  style: const TextStyle(
                    color: AppTheme.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 14,
                      color: Colors.blueGrey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        cours.professeur,
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.blueGrey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        cours.salle,
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Icon(cours.icone, color: cours.couleur, size: 24),
        ],
      ),
    );
  }
}
