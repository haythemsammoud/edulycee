import 'statut_scolaire.dart';

class Eleve {
  final String id;
  final String uid;
  final String nom;
  final String prenom;
  final String classeId;
  final String? photoUrl;
  final List<String> parentsIds;
  final DateTime dateInscription;
  final StatutScolaire statut;

  const Eleve({
    required this.id,
    required this.uid,
    required this.nom,
    required this.prenom,
    required this.classeId,
    this.photoUrl,
    required this.parentsIds,
    required this.dateInscription,
    required this.statut,
  });
}
