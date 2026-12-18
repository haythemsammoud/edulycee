class Classe {
  final String id;
  final String nom;
  final String niveau;
  final String section;
  final String anneeScolaire;
  final String professeurPrincipalId;
  final List<String> elevesIds;

  const Classe({
    required this.id,
    required this.nom,
    required this.niveau,
    required this.section,
    required this.anneeScolaire,
    required this.professeurPrincipalId,
    required this.elevesIds,
  });
}
