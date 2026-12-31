import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/repositories/utilisateur_repository.dart';
import '../models/utilisateur_model.dart';

class UtilisateurRepositoryImpl implements UtilisateurRepository {
  final FirebaseFirestore firestore;

  UtilisateurRepositoryImpl({
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  static const String collection = 'utilisateurs';

  @override
  Future<void> enregistrerProfil(UtilisateurModel utilisateur) async {
    final document = firestore
        .collection(collection)
        .doc(utilisateur.uid);

    await document.set(
      utilisateur.toMap(),
      SetOptions(merge: true),
    );
  }

  @override
  Future<UtilisateurModel?> recupererProfil(String uid) async {
    final document = await firestore
        .collection(collection)
        .doc(uid)
        .get();

    if (!document.exists || document.data() == null) {
      return null;
    }

    return UtilisateurModel.fromMap(document.data()!);
  }
}