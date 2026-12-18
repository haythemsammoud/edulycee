import '../../domain/entities/classe.dart';

class ClasseModel extends Classe {
  const ClasseModel({
    required super.id,
    required super.nom,
    required super.niveau,
    required super.section,
    required super.anneeScolaire,
    required super.professeurPrincipalId,
    required super.elevesIds,
  });

  factory ClasseModel.fromJson(Map<String, dynamic> json) {
    return ClasseModel(
      id: json['id'] as String,
      nom: json['nom'] as String,
      niveau: json['niveau'] as String,
      section: json['section'] as String,
      anneeScolaire: json['anneeScolaire'] as String,
      professeurPrincipalId: json['professeurPrincipalId'] as String,
      elevesIds: List<String>.from(json['elevesIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'niveau': niveau,
      'section': section,
      'anneeScolaire': anneeScolaire,
      'professeurPrincipalId': professeurPrincipalId,
      'elevesIds': elevesIds,
    };
  }
}
