class Evaluation {
  final String id;
  final String titre;
  final String matiereId;
  final String professeurId;
  final String classeId;
  final String type;
  final DateTime date;
  final double coefficient;
  final double noteMaximale;
  final String? description;

  const Evaluation({
    required this.id,
    required this.titre,
    required this.matiereId,
    required this.professeurId,
    required this.classeId,
    required this.type,
    required this.date,
    required this.coefficient,
    required this.noteMaximale,
    this.description,
  });
}
