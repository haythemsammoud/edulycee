import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/absence.dart';

class AbsenceModel extends Absence {
  const AbsenceModel({
    required super.id,
    required super.eleveId,
    required super.date,
    required super.matiereId,
    required super.horaire,
    required super.motif,
    required super.justifiee,
  });

  factory AbsenceModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data()!;

    final dateValue = data['date'];

    return AbsenceModel(
      id: document.id,
      eleveId: data['eleveId'] as String,
      date: dateValue is Timestamp
          ? dateValue.toDate()
          : DateTime.parse(dateValue as String),
      matiereId: data['matiereId'] as String,
      horaire: data['horaire'] as String,
      motif: data['motif'] as String,
      justifiee: data['justifiee'] as bool,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'eleveId': eleveId,
      'date': Timestamp.fromDate(date),
      'matiereId': matiereId,
      'horaire': horaire,
      'motif': motif,
      'justifiee': justifiee,
    };
  }
}
