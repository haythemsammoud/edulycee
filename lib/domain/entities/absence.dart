class Absence {
  final String id;
  final String eleveId;
  final DateTime date;
  final String matiereId;
  final String horaire;
  final String motif;
  final bool justifiee;

  const Absence({
    required this.id,
    required this.eleveId,
    required this.date,
    required this.matiereId,
    required this.horaire,
    required this.motif,
    required this.justifiee,
  });
}
