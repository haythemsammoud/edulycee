import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/absence.dart';
import '../../domain/repositories/absence_repository.dart';
import '../models/absence_model.dart';

class AbsenceRepositoryImpl implements AbsenceRepository {
  final FirebaseFirestore firestore;

  AbsenceRepositoryImpl({FirebaseFirestore? firestore})
    : firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<Absence>> recupererAbsencesEleve(String eleveId) async {
    final snapshot = await firestore
        .collection('absences')
        .where('eleveId', isEqualTo: eleveId)
        .get();

    return snapshot.docs
        .map((document) => AbsenceModel.fromFirestore(document))
        .toList();
  }

  @override
  Future<void> ajouterAbsence(Absence absence) async {
    final model = AbsenceModel(
      id: absence.id,
      eleveId: absence.eleveId,
      date: absence.date,
      matiereId: absence.matiereId,
      horaire: absence.horaire,
      motif: absence.motif,
      justifiee: absence.justifiee,
    );

    await firestore
        .collection('absences')
        .doc(absence.id)
        .set(model.toFirestore());
  }

  @override
  Future<void> modifierAbsence(Absence absence) async {
    final model = AbsenceModel(
      id: absence.id,
      eleveId: absence.eleveId,
      date: absence.date,
      matiereId: absence.matiereId,
      horaire: absence.horaire,
      motif: absence.motif,
      justifiee: absence.justifiee,
    );

    await firestore
        .collection('absences')
        .doc(absence.id)
        .update(model.toFirestore());
  }

  @override
  Future<void> supprimerAbsence(String absenceId) async {
    await firestore.collection('absences').doc(absenceId).delete();
  }
}
