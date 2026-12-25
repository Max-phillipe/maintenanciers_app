import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import '../models/facture.dart';
import '../models/maintenancier.dart';
import '../services/api_service.dart';
import '../services/pdf_service.dart';

const Color _bleu = Color(0xFF1D4ED8);

class FactureScreen extends StatefulWidget {
  final Maintenancier maintenancier;

  const FactureScreen({super.key, required this.maintenancier});

  @override
  State<FactureScreen> createState() => _FactureScreenState();
}

class _FactureScreenState extends State<FactureScreen> {
  final TextEditingController nomCtrl = TextEditingController();
  final TextEditingController prenomCtrl = TextEditingController();
  final TextEditingController prestationCtrl = TextEditingController();
  final TextEditingController montantCtrl = TextEditingController();

  bool enCours = false;

  @override
  void dispose() {
    nomCtrl.dispose();
    prenomCtrl.dispose();
    prestationCtrl.dispose();
    montantCtrl.dispose();
    super.dispose();
  }

  void _message(String texte) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texte)),
    );
  }

  InputDecoration _champ(String libelle) {
    return InputDecoration(
      labelText: libelle,
      filled: true,
      fillColor: Colors.white,
      border: const OutlineInputBorder(),
    );
  }

  Future<void> _generer() async {
    final double? montant = double.tryParse(montantCtrl.text.trim());

    if (nomCtrl.text.trim().isEmpty ||
        prenomCtrl.text.trim().isEmpty ||
        prestationCtrl.text.trim().isEmpty ||
        montant == null ||
        montant <= 0) {
      _message('Remplis tous les champs (montant : un nombre positif).');
      return;
    }

    setState(() {
      enCours = true;
    });

    final DateTime maintenant = DateTime.now();
    final Facture facture = Facture(
      numero: DateFormat('yyyyMMdd-HHmmss').format(maintenant),
      date: DateFormat('dd/MM/yyyy').format(maintenant),
      nomClient: nomCtrl.text.trim(),
      prenomClient: prenomCtrl.text.trim(),
      maintenancier: widget.maintenancier,
      prestation: prestationCtrl.text.trim(),
      montant: montant,
    );

    final bool enregistree = await ApiService.enregistrerFacture(facture);

    if (!mounted) return;

    _message(
      enregistree
          ? 'Facture enregistrée dans la base de données.'
          : 'Facture non enregistrée (serveur injoignable). Le PDF est quand même créé.',
    );

    setState(() {
      enCours = false;
    });

    await PdfService.genererEtAfficher(facture);
  }

  @override
  Widget build(BuildContext context) {
    final String dateDuJour = DateFormat('dd/MM/yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        backgroundColor: _bleu,
        foregroundColor: Colors.white,
        title: const Text(
          'Facture',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Maintenancier : ${widget.maintenancier.nom}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('Date : $dateDuJour'),
            const SizedBox(height: 20),
            TextField(controller: nomCtrl, decoration: _champ('Nom du client')),
            const SizedBox(height: 14),
            TextField(
              controller: prenomCtrl,
              decoration: _champ('Prénom du client'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: prestationCtrl,
              decoration: _champ('Prestation'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: montantCtrl,
              keyboardType: TextInputType.number,
              decoration: _champ('Montant (FCFA)'),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _bleu,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: enCours ? null : _generer,
                child: enCours
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Text('Générer le PDF'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}