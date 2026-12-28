import 'package:material_ui/material_ui.dart';
import '../../themes/app_theme.dart';

class EmploiDuTempsParentPage extends StatefulWidget {
  const EmploiDuTempsParentPage({super.key});

  @override
  State<EmploiDuTempsParentPage> createState() =>
      _EmploiDuTempsParentPageState();
}

class _EmploiDuTempsParentPageState extends State<EmploiDuTempsParentPage> {
  int _jourSelectionne = 0;

  final List<String> _jours = [
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
  ];

  final Map<String, List<_CoursParent>> _emploiDuTemps = {
    'Lundi': [
      _CoursParent(
        matiere: 'Mathématiques',
        professeur: 'M. Ben Salah',
        salle: 'Salle 12',
        debut: '08:00',
        fin: '09:30',
        couleur: Colors.blue,
        icone: Icons.calculate_outlined,
      ),
      _CoursParent(
        matiere: 'Français',
        professeur: 'Mme Trabelsi',
        salle: 'Salle 08',
        debut: '09:45',
        fin: '11:15',
        couleur: Colors.orange,
        icone: Icons.menu_book_outlined,
      ),
      _CoursParent(
        matiere: 'Physique',
        professeur: 'M. Amri',
        salle: 'Laboratoire 1',
        debut: '13:00',
        fin: '14:30',
        couleur: Colors.purple,
        icone: Icons.science_outlined,
      ),
    ],
    'Mardi': [
      _CoursParent(
        matiere: 'Anglais',
        professeur: 'Mme Mansour',
        salle: 'Salle 05',
        debut: '08:00',
        fin: '09:30',
        couleur: Colors.green,
        icone: Icons.language_outlined,
      ),
      _CoursParent(
        matiere: 'Sciences',
        professeur: 'M. Khelifi',
        salle: 'Laboratoire 2',
        debut: '09:45',
        fin: '11:15',
        couleur: Colors.teal,
        icone: Icons.biotech_outlined,
      ),
      _CoursParent(
        matiere: 'Informatique',
        professeur: 'Mme Saidi',
        salle: 'Salle informatique',
        debut: '13:00',
        fin: '14:30',
        couleur: Colors.indigo,
        icone: Icons.computer_outlined,
      ),
    ],
    'Mercredi': [
      _CoursParent(
        matiere: 'Arabe',
        professeur: 'M. Jaziri',
        salle: 'Salle 10',
        debut: '08:00',
        fin: '09:30',
        couleur: Colors.deepOrange,
        icone: Icons.menu_book_outlined,
      ),
      _CoursParent(
        matiere: 'Histoire-Géographie',
        professeur: 'Mme Gharbi',
        salle: 'Salle 07',
        debut: '09:45',
        fin: '11:15',
        couleur: Colors.brown,
        icone: Icons.public_outlined,
      ),
    ],
    'Jeudi': [
      _CoursParent(
        matiere: 'Mathématiques',
        professeur: 'M. Ben Salah',
        salle: 'Salle 12',
        debut: '08:00',
        fin: '09:30',
        couleur: Colors.blue,
        icone: Icons.calculate_outlined,
      ),
      _CoursParent(
        matiere: 'Philosophie',
        professeur: 'Mme Ayari',
        salle: 'Salle 06',
        debut: '09:45',
        fin: '11:15',
        couleur: Colors.pink,
        icone: Icons.psychology_outlined,
      ),
      _CoursParent(
        matiere: 'Éducation physique',
        professeur: 'M. Haddad',
        salle: 'Terrain sportif',
        debut: '13:00',
        fin: '14:30',
        couleur: Colors.green,
        icone: Icons.sports_soccer_outlined,
      ),
    ],
    'Vendredi': [
      _CoursParent(
        matiere: 'Français',
        professeur: 'Mme Trabelsi',
        salle: 'Salle 08',
        debut: '08:00',
        fin: '09:30',
        couleur: Colors.orange,
        icone: Icons.menu_book_outlined,
      ),
      _CoursParent(
        matiere: 'Anglais',
        professeur: 'Mme Mansour',
        salle: 'Salle 05',
        debut: '09:45',
        fin: '11:15',
        couleur: Colors.green,
        icone: Icons.language_outlined,
      ),
    ],
    'Samedi': [],
  };

  @override
  Widget build(BuildContext context) {
    final jour = _jours[_jourSelectionne];
    final coursDuJour = _emploiDuTemps[jour] ?? [];

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Emploi du temps',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.textColor,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEnfantCard(),
            const SizedBox(height: 24),
            const Text(
              'Planning de votre enfant',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Consultez les cours de chaque journée.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            _buildJoursSelector(),
            const SizedBox(height: 22),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  color: AppTheme.primaryColor,
                  size: 19,
                ),
                const SizedBox(width: 9),
                Text(
                  'Cours du $jour',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (coursDuJour.isEmpty)
              _buildJourVide()
            else
              ...coursDuJour.map(
                (cours) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _CoursParentCard(cours: cours),
                ),
              ),
            const SizedBox(height: 12),
            _buildInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildEnfantCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ahmed Ben Ali',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  '3ème année secondaire',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                SizedBox(height: 3),
                Text(
                  'Année scolaire 2026–2027',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJoursSelector() {
    return SizedBox(
      height: 43,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _jours.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selectionne = _jourSelectionne == index;

          return ChoiceChip(
            label: Text(_jours[index]),
            selected: selectionne,
            onSelected: (selected) {
              setState(() {
                _jourSelectionne = index;
              });
            },
            selectedColor: AppTheme.primaryColor,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selectionne ? Colors.white : AppTheme.textColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            side: BorderSide(
              color: selectionne ? AppTheme.primaryColor : Colors.grey.shade200,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  Widget _buildJourVide() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_available_outlined,
            size: 45,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          const Text(
            'Aucun cours prévu',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Votre enfant n’a pas de cours ce jour.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.15)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppTheme.primaryColor, size: 21),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Cet emploi du temps contient des données de démonstration. '
              'Il sera relié aux données réelles de l’établissement '
              'dans une prochaine étape.',
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: AppTheme.textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CoursParent {
  final String matiere;
  final String professeur;
  final String salle;
  final String debut;
  final String fin;
  final Color couleur;
  final IconData icone;

  const _CoursParent({
    required this.matiere,
    required this.professeur,
    required this.salle,
    required this.debut,
    required this.fin,
    required this.couleur,
    required this.icone,
  });
}

class _CoursParentCard extends StatelessWidget {
  final _CoursParent cours;

  const _CoursParentCard({required this.cours});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: cours.couleur.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(cours.icone, color: cours.couleur, size: 24),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cours.matiere,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  cours.professeur,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(
                      Icons.room_outlined,
                      size: 13,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        cours.salle,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                cours.debut,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                cours.fin,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
