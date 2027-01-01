import 'package:cloud_firestore/cloud_firestore.dart';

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

  // Conversion depuis Firestore
  factory NoteModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();

    if (data == null) {
      throw StateError('Les données de cette note sont absentes.');
    }

    final dateValue = data['date'];

    return NoteModel(
      id: document.id,
      eleveId: data['eleveId'] as String,
      matiereId: data['matiereId'] as String,
      professeurId: data['professeurId'] as String,
      valeur: (data['valeur'] as num).toDouble(),
      coefficient: (data['coefficient'] as num).toDouble(),
      typeEvaluation: data['typeEvaluation'] as String,
      commentaire: data['commentaire'] as String?,
      date: dateValue is Timestamp
          ? dateValue.toDate()
          : DateTime.parse(dateValue as String),
      competenceId: data['competenceId'] as String?,
    );
  }

  // Conversion vers Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'eleveId': eleveId,
      'matiereId': matiereId,
      'professeurId': professeurId,
      'valeur': valeur,
      'coefficient': coefficient,
      'typeEvaluation': typeEvaluation,
      'commentaire': commentaire,
      'date': Timestamp.fromDate(date),
      'competenceId': competenceId,
    };
  }
}
