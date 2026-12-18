class Note {
  final String id;
  final String eleveId;
  final String matiereId;
  final String professeurId;
  final double valeur;
  final double coefficient;
  final String typeEvaluation;
  final String? commentaire;
  final DateTime date;
  final String? competenceId;

  const Note({
    required this.id,
    required this.eleveId,
    required this.matiereId,
    required this.professeurId,
    required this.valeur,
    required this.coefficient,
    required this.typeEvaluation,
    this.commentaire,
    required this.date,
    this.competenceId,
  });
}
