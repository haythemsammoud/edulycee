import '../../domain/entities/note.dart';

class NoteModel extends Note {
  const NoteModel({
    required super.id,
    required super.eleveId,
    required super.matiereId,
    required super.professeurId,
    required super.valeur,
    required super.coefficient,
    required super.typeEvaluation,
    super.commentaire,
    required super.date,
    super.competenceId,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as String,
      eleveId: json['eleveId'] as String,
      matiereId: json['matiereId'] as String,
      professeurId: json['professeurId'] as String,
      valeur: (json['valeur'] as num).toDouble(),
      coefficient: (json['coefficient'] as num).toDouble(),
      typeEvaluation: json['typeEvaluation'] as String,
      commentaire: json['commentaire'] as String?,
      date: DateTime.parse(json['date'] as String),
      competenceId: json['competenceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'eleveId': eleveId,
      'matiereId': matiereId,
      'professeurId': professeurId,
      'valeur': valeur,
      'coefficient': coefficient,
      'typeEvaluation': typeEvaluation,
      'commentaire': commentaire,
      'date': date.toIso8601String(),
      'competenceId': competenceId,
    };
  }
}
