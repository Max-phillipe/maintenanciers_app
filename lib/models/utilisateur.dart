class Utilisateur {
  final int id;
  final String nom;
  final String prenom;
  final String telephone;

  const Utilisateur({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
  });

  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      id: json['id'] as int,
      nom: json['nom'] as String,
      prenom: (json['prenom'] as String?) ?? '',
      telephone: json['telephone'] as String,
    );
  }
}