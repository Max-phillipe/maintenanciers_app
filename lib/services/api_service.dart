import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';
import '../data/maintenanciers_data.dart';
import '../models/facture.dart';
import '../models/maintenancier.dart';
import 'auth_service.dart';

class ApiService {
  static Future<List<Maintenancier>> chargerMaintenanciers() async {
    try {
      final Uri adresse = Uri.parse('$apiUrl/maintenanciers.php');
      final http.Response reponse =
      await http.get(adresse).timeout(const Duration(seconds: 5));

      if (reponse.statusCode == 200) {
        final List<dynamic> donnees =
        jsonDecode(utf8.decode(reponse.bodyBytes));
        return donnees
            .map((j) => Maintenancier.fromJson(j as Map<String, dynamic>))
            .toList();
      }
    } catch (erreur) {
      // ignore: avoid_print
      print('API : ERREUR -> $erreur');
    }
    return listeMaintenanciers;
  }

  // Retourne true si la facture est bien enregistrée dans MySQL.
  static Future<bool> enregistrerFacture(Facture facture) async {
    try {
      final http.Response reponse = await http
          .post(
        Uri.parse('$apiUrl/factures.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'numero': facture.numero,
          'utilisateur_id': AuthService.utilisateur?.id,
          'maintenancier_id': facture.maintenancier.id,
          'nom_client': facture.nomClient,
          'prenom_client': facture.prenomClient,
          'prestation': facture.prestation,
          'montant': facture.montant,
        }),
      )
          .timeout(const Duration(seconds: 8));

      // ignore: avoid_print
      print('FACTURE : code ${reponse.statusCode} -> ${reponse.body}');
      return reponse.statusCode == 200;
    } catch (erreur) {
      // ignore: avoid_print
      print('FACTURE : ERREUR -> $erreur');
      return false;
    }
  }
}