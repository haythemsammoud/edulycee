import '../entities/absence.dart';

abstract class AbsenceRepository {
  Future<List<Absence>> recupererAbsencesEleve(String eleveId);

  Future<void> ajouterAbsence(Absence absence);

  Future<void> modifierAbsence(Absence absence);

  Future<void> supprimerAbsence(String absenceId);
}
