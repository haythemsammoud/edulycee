import '../../data/models/utilisateur_model.dart';

abstract class UtilisateurRepository {
  Future<void> enregistrerProfil(UtilisateurModel utilisateur);

  Future<UtilisateurModel?> recupererProfil(String uid);
}
