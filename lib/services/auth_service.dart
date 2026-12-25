import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';
import '../models/utilisateur.dart';

class AuthService {
  static Utilisateur? utilisateur;

  static Future<String?> inscrire(
      String nom,
      String prenom,
      String telephone,
      String motDePasse,
      ) {
    return _envoyer('inscription.php', {
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'mot_de_passe': motDePasse,
    });
  }

  static Future<String?> connecter(String telephone, String motDePasse) {
    return _envoyer('login.php', {
      'telephone': telephone,
      'mot_de_passe': motDePasse,
    });
  }

  static void deconnecter() {
    utilisateur = null;
  }

  static Future<String?> _envoyer(
      String fichier,
      Map<String, String> donnees,
      ) async {
    http.Response reponse;

    try {
      reponse = await http
          .post(
        Uri.parse('$apiUrl/$fichier'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(donnees),
      )
          .timeout(const Duration(seconds: 8));
    } catch (erreur) {
      // ignore: avoid_print
      print('AUTH : pas de réponse -> $erreur');
      return 'Serveur injoignable. Vérifie que XAMPP est allumé.';
    }

    // ignore: avoid_print
    print('AUTH : code ${reponse.statusCode} -> ${reponse.body}');

    try {
      final dynamic corps = jsonDecode(utf8.decode(reponse.bodyBytes));

      if (reponse.statusCode == 200) {
        utilisateur = Utilisateur.fromJson(corps as Map<String, dynamic>);
        return null;
      }
      return (corps['erreur'] as String?) ?? 'Erreur inconnue.';
    } catch (erreur) {
      // ignore: avoid_print
      print('AUTH : réponse illisible -> $erreur');
      return 'Le serveur a répondu une erreur (code ${reponse.statusCode}). '
          'Vérifie la base de données.';
    }
  }
}