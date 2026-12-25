import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/maintenancier.dart';
import '../widgets/photo_maintenancier.dart';
import 'facture_screen.dart';

const Color _bleu = Color(0xFF1D4ED8);

class DetailScreen extends StatelessWidget {
  final Maintenancier maintenancier;

  const DetailScreen({super.key, required this.maintenancier});

  Future<void> _ouvrir(String adresse) async {
    final Uri uri = Uri.parse(adresse);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final Maintenancier m = maintenancier;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        backgroundColor: _bleu,
        foregroundColor: Colors.white,
        title: const Text(
          'Détail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhotoMaintenancier(
              maintenancier: m,
              largeur: double.infinity,
              hauteur: 180,
              rayon: 14,
            ),
            const SizedBox(height: 16),
            Text(
              m.nom,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.white,
              elevation: 0,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFD6E0F5)),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                title: const Text('Spécialité'),
                subtitle: Text(
                  '${m.specialite}\n${m.quartier} · ${m.ville}',
                  style: const TextStyle(color: Colors.black87),
                ),
                isThreeLine: true,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Téléphone : +${m.telephone}',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 24),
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
                onPressed: () => _ouvrir('tel:+${m.telephone}'),
                child: const Text('Appeler'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: _bleu,
                  side: const BorderSide(color: _bleu, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _ouvrir('https://wa.me/${m.telephone}'),
                child: const Text('WhatsApp'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B1B3A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FactureScreen(maintenancier: m),
                    ),
                  );
                },
                child: const Text('Générer une facture'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}