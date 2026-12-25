import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../models/maintenancier.dart';

class PhotoMaintenancier extends StatelessWidget {
  final Maintenancier maintenancier;
  final double largeur;
  final double hauteur;
  final double rayon;

  const PhotoMaintenancier({
    super.key,
    required this.maintenancier,
    required this.largeur,
    required this.hauteur,
    this.rayon = 12,
  });

  @override
  Widget build(BuildContext context) {
    final Widget secours = Container(
      width: largeur,
      height: hauteur,
      color: const Color(0xFFD6E0F5),
      child: Icon(
        Icons.person,
        size: hauteur * 0.5,
        color: const Color(0xFF1D4ED8),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(rayon),
      child: maintenancier.photo.isEmpty
          ? secours
          : Image.network(
              '$apiUrl/images/${maintenancier.photo}',
              width: largeur,
              height: hauteur,
              fit: BoxFit.cover,
              errorBuilder: (context, erreur, trace) => secours,
            ),
    );
  }
}