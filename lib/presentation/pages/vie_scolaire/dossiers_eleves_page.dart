import 'package:material_ui/material_ui.dart';
import '../../themes/app_theme.dart';

class DossiersElevesPage extends StatefulWidget {
  const DossiersElevesPage({super.key});

  @override
  State<DossiersElevesPage> createState() => _DossiersElevesPageState();
}

class _DossiersElevesPageState extends State<DossiersElevesPage> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedFilter = 'Tous';

  final List<Map<String, String>> _eleves = [
    {
      'nom': 'Ahmed Ben Ali',
      'classe': '3ème année secondaire',
      'matricule': 'ELV001',
      'telephone': '22123456',
      'email': 'ahmed@example.com',
      'statut': 'Actif',
    },
    {
      'nom': 'Sarra Trabelsi',
      'classe': '2ème année secondaire',
      'matricule': 'ELV002',
      'telephone': '22345678',
      'email': 'sarra@example.com',
      'statut': 'Actif',
    },
    {
      'nom': 'Youssef Mansouri',
      'classe': '1ère année secondaire',
      'matricule': 'ELV003',
      'telephone': '22567890',
      'email': 'youssef@example.com',
      'statut': 'En attente',
    },
    {
      'nom': 'Mariem Ben Salah',
      'classe': '3ème année secondaire',
      'matricule': 'ELV004',
      'telephone': '22789012',
      'email': 'mariem@example.com',
      'statut': 'Suspendu',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _filteredEleves {
    final search = _searchController.text.toLowerCase().trim();

    return _eleves.where((eleve) {
      final matchesSearch =
          eleve['nom']!.toLowerCase().contains(search) ||
          eleve['classe']!.toLowerCase().contains(search) ||
          eleve['matricule']!.toLowerCase().contains(search);

      final matchesFilter =
          _selectedFilter == 'Tous' || eleve['statut'] == _selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  Color _statusColor(String statut) {
    switch (statut) {
      case 'Actif':
        return Colors.green;
      case 'Suspendu':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final actifs = _eleves.where((e) => e['statut'] == 'Actif').length;
    final suspendus = _eleves.where((e) => e['statut'] == 'Suspendu').length;
    final attente = _eleves.where((e) => e['statut'] == 'En attente').length;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Dossiers des élèves'),
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Suivi des dossiers',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Consultez les informations des élèves.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _buildStat(
                          'Total',
                          _eleves.length.toString(),
                          Colors.blue,
                          Icons.people,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildStat(
                          'Actifs',
                          actifs.toString(),
                          Colors.green,
                          Icons.check_circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildStat(
                          'Suspendus',
                          suspendus.toString(),
                          Colors.red,
                          Icons.block,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildStat(
                          'Attente',
                          attente.toString(),
                          Colors.orange,
                          Icons.hourglass_empty,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  TextField(
                    controller: _searchController,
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
                  const SizedBox(height: 14),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Tous', 'Actif', 'Suspendu', 'En attente'].map(
                        (filter) {
                          final selected = _selectedFilter == filter;

                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(filter),
                              selected: selected,
                              selectedColor: AppTheme.primaryColor.withValues(
                                alpha: 0.15,
                              ),
                              onSelected: (_) {
                                setState(() {
                                  _selectedFilter = filter;
                                });
                              },
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _filteredEleves.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.folder_off_outlined,
                            size: 50,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 10),
                          const Text('Aucun dossier trouvé'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: _filteredEleves.length,
                      itemBuilder: (context, index) {
                        final eleve = _filteredEleves[index];
                        return _buildEleveCard(eleve);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildEleveCard(Map<String, String> eleve) {
    final statut = eleve['statut']!;
    final color = _statusColor(statut);

    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primaryColor.withValues(
                    alpha: 0.12,
                  ),
                  child: const Icon(Icons.person, color: AppTheme.primaryColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eleve['nom']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        eleve['classe']!,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    statut,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildInfo(Icons.badge_outlined, 'Matricule', eleve['matricule']!),
            const SizedBox(height: 9),
            _buildInfo(Icons.phone_outlined, 'Téléphone', eleve['telephone']!),
            const SizedBox(height: 9),
            _buildInfo(Icons.email_outlined, 'Email', eleve['email']!),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 17, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Text(
          '$label : ',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
