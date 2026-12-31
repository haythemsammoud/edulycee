import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/models/utilisateur_model.dart';
import '../../../data/repositories/utilisateur_repository_impl.dart';

import '../eleve/eleve_dashboard_page.dart';
import '../professeur/professeur_dashboard_page.dart';
import '../parent/parent_dashboard_page.dart';
import '../administration/administration_dashboard_page.dart';
import '../vie_scolaire/vie_scolaire_dashboard_page.dart';

class ChoixRolePage extends StatefulWidget {
  final Future<void> Function(String role)? onRoleContinue;

  const ChoixRolePage({super.key, this.onRoleContinue});

  @override
  State<ChoixRolePage> createState() => _ChoixRolePageState();
}

class _ChoixRolePageState extends State<ChoixRolePage> {
  static const Color _primaryColor = Color(0xFF2563EB);
  static const Color _backgroundColor = Color(0xFFF7F9FC);
  static const Color _textColor = Color(0xFF172554);

  String? _roleSelectionne;
  bool _chargement = false;

  final List<Map<String, dynamic>> _roles = [
    {
      'nom': 'Élève',
      'description': 'Consulter mes notes et devoirs',
      'icone': Icons.school_rounded,
    },
    {
      'nom': 'Professeur',
      'description': 'Gérer mes classes et évaluations',
      'icone': Icons.person_rounded,
    },
    {
      'nom': 'Parent',
      'description': 'Suivre la scolarité de mon enfant',
      'icone': Icons.family_restroom_rounded,
    },
    {
      'nom': 'Administration',
      'description': 'Gérer les utilisateurs et les classes',
      'icone': Icons.admin_panel_settings_rounded,
    },
    {
      'nom': 'Vie Scolaire',
      'description': 'Gérer les absences et les incidents',
      'icone': Icons.assignment_rounded,
    },
  ];

  void _selectionnerRole(String role) {
    setState(() {
      _roleSelectionne = role;
    });
  }

  Future<void> _continuer() async {
    if (_roleSelectionne == null || _chargement) {
      return;
    }

    setState(() {
      _chargement = true;
    });

    try {
      // Callback utilisé par les tests sans Firebase.
      if (widget.onRoleContinue != null) {
        await widget.onRoleContinue!(_roleSelectionne!);
      } else {
        final utilisateur = FirebaseAuth.instance.currentUser;

        if (utilisateur == null) {
          throw Exception('Aucun utilisateur connecté.');
        }

        final repository = UtilisateurRepositoryImpl();

        final ancienProfil = await repository.recupererProfil(utilisateur.uid);

        final maintenant = DateTime.now();

        final profil = UtilisateurModel(
          uid: utilisateur.uid,
          email: utilisateur.email ?? '',
          role: _roleSelectionne!,
          createdAt: ancienProfil?.createdAt ?? maintenant,
          updatedAt: maintenant,
        );

        await repository.enregistrerProfil(profil);
      }

      if (!mounted) return;

      Widget page;

      switch (_roleSelectionne) {
        case 'Élève':
          page = const EleveDashboardPage();
          break;

        case 'Professeur':
          page = const ProfesseurDashboardPage();
          break;

        case 'Parent':
          page = const ParentDashboardPage();
          break;

        case 'Administration':
          page = const AdministrationDashboardPage();
          break;

        case 'Vie Scolaire':
          page = const VieScolaireDashboardPage();
          break;

        default:
          return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur : ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _chargement = false;
        });
      }
    }
  }

  Widget _construireCarteRole({
    required String nom,
    required String description,
    required IconData icone,
  }) {
    final selectionne = _roleSelectionne == nom;

    return InkWell(
      onTap: () => _selectionnerRole(nom),
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selectionne
              ? _primaryColor.withValues(alpha: 0.08)
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selectionne ? _primaryColor : Colors.grey.shade200,
            width: selectionne ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 34, color: _primaryColor),
            const SizedBox(height: 8),
            Text(
              nom,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: selectionne ? _primaryColor : _textColor,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              description,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
            if (selectionne) ...[
              const SizedBox(height: 5),
              const Icon(Icons.check_circle, color: _primaryColor, size: 19),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text('Choix du profil'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: _textColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              const Text(
                'Choisissez votre profil',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Accédez à votre espace',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 22),

              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 14,
                    runSpacing: 14,
                    alignment: WrapAlignment.center,
                    children: _roles.map((role) {
                      return SizedBox(
                        width: (MediaQuery.of(context).size.width - 54) / 2,
                        height: 155,
                        child: _construireCarteRole(
                          nom: role['nom'] as String,
                          description: role['description'] as String,
                          icone: role['icone'] as IconData,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _roleSelectionne == null || _chargement
                      ? null
                      : _continuer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _chargement
                      ? const SizedBox(
                          width: 23,
                          height: 23,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Continuer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
