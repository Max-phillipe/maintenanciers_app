import 'maintenancier.dart';

class Facture {
  final String numero;
  final String date;
  final String nomClient;
  final String prenomClient;
  final Maintenancier maintenancier;
  final String prestation;
  final double montant;

  const Facture({
    required this.numero,
    required this.date,
    required this.nomClient,
    required this.prenomClient,
    required this.maintenancier,
    required this.prestation,
    required this.montant,
  });
}