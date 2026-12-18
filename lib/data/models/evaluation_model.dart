import '../../domain/entities/evaluation.dart';

class EvaluationModel extends Evaluation {
  const EvaluationModel({
    required super.id,
    required super.titre,
    required super.matiereId,
    required super.professeurId,
    required super.classeId,
    required super.type,
    required super.date,
    required super.coefficient,
    required super.noteMaximale,
    super.description,
  });

  factory EvaluationModel.fromJson(Map<String, dynamic> json) {
    return EvaluationModel(
      id: json['id'] as String,
      titre: json['titre'] as String,
      matiereId: json['matiereId'] as String,
      professeurId: json['professeurId'] as String,
      classeId: json['classeId'] as String,
      type: json['type'] as String,
      date: DateTime.parse(json['date'] as String),
      coefficient: (json['coefficient'] as num).toDouble(),
      noteMaximale: (json['noteMaximale'] as num).toDouble(),
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'matiereId': matiereId,
      'professeurId': professeurId,
      'classeId': classeId,
      'type': type,
      'date': date.toIso8601String(),
      'coefficient': coefficient,
      'noteMaximale': noteMaximale,
      'description': description,
    };
  }
}
