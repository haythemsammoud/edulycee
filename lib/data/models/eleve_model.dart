import '../../domain/entities/eleve.dart';
import '../../domain/entities/statut_scolaire.dart';

class EleveModel extends Eleve {
  const EleveModel({
    required super.id,
    required super.uid,
    required super.nom,
    required super.prenom,
    required super.classeId,
    super.photoUrl,
    required super.parentsIds,
    required super.dateInscription,
    required super.statut,
  });

  factory EleveModel.fromJson(Map<String, dynamic> json) {
    return EleveModel(
      id: json['id'] as String,
      uid: json['uid'] as String,
      nom: json['nom'] as String,
      prenom: json['prenom'] as String,
      classeId: json['classeId'] as String,
      photoUrl: json['photoUrl'] as String?,
      parentsIds: List<String>.from(json['parentsIds'] ?? []),
      dateInscription: DateTime.parse(json['dateInscription'] as String),
      statut: StatutScolaire.values.firstWhere(
        (element) => element.name == json['statut'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uid': uid,
      'nom': nom,
      'prenom': prenom,
      'classeId': classeId,
      'photoUrl': photoUrl,
      'parentsIds': parentsIds,
      'dateInscription': dateInscription.toIso8601String(),
      'statut': statut.name,
    };
  }
}
