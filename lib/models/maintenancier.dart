class Maintenancier {
  final int id;
  final String nom;
  final String specialite;
  final String quartier;
  final String ville;
  final String telephone;
  final double latitude;
  final double longitude;
  final String photo;

  const Maintenancier({
    required this.id,
    required this.nom,
    required this.specialite,
    required this.quartier,
    required this.ville,
    required this.telephone,
    required this.latitude,
    required this.longitude,
    this.photo = '',
  });

  factory Maintenancier.fromJson(Map<String, dynamic> json) {
    return Maintenancier(
      id: json['id'] as int,
      nom: json['nom'] as String,
      specialite: json['specialite'] as String,
      quartier: json['quartier'] as String,
      ville: json['ville'] as String,
      telephone: json['telephone'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      photo: (json['photo'] as String?) ?? '',
    );
  }
}