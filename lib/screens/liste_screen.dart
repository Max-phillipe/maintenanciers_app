import 'package:material_ui/material_ui.dart';
import '../models/maintenancier.dart';
import '../services/auth_service.dart';
import '../widgets/photo_maintenancier.dart';
import 'connexion_screen.dart';
import 'detail_screen.dart';

const Color bleu = Color(0xFF1D4ED8);

class ListeScreen extends StatefulWidget {
  final List<Maintenancier> maintenanciers;

  const ListeScreen({super.key, required this.maintenanciers});

  @override
  State<ListeScreen> createState() => _ListeScreenState();
}

class _ListeScreenState extends State<ListeScreen> {
  String villeChoisie = 'Tous';

  @override
  Widget build(BuildContext context) {
    final List<Maintenancier> affiches = villeChoisie == 'Tous'
        ? widget.maintenanciers
        : widget.maintenanciers.where((m) => m.ville == villeChoisie).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        backgroundColor: bleu,
        foregroundColor: Colors.white,
        title: const Text(
          'Maintenanciers',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            icon: const Icon(Icons.logout),
            onPressed: () {
              AuthService.deconnecter();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const ConnexionScreen(),
                ),
                    (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: ['Tous', 'Abomey', 'Bohicon'].map((ville) {
                final bool actif = villeChoisie == ville;
                return ChoiceChip(
                  label: Text(ville),
                  selected: actif,
                  selectedColor: bleu,
                  checkmarkColor: Colors.white,
                  labelStyle: TextStyle(
                    color: actif ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() {
                      villeChoisie = ville;
                    });
                  },
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: affiches.length,
              itemBuilder: (context, index) {
                final Maintenancier m = affiches[index];
                return Card(
                  color: Colors.white,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: Color(0xFFD6E0F5)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: PhotoMaintenancier(
                      maintenancier: m,
                      largeur: 64,
                      hauteur: 64,
                    ),
                    title: Text(
                      m.nom,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${m.specialite}\n${m.quartier} · ${m.ville}',
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right, color: bleu),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(maintenancier: m),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}