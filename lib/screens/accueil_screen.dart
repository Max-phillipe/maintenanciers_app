import 'package:material_ui/material_ui.dart';
import '../data/maintenanciers_data.dart';
import '../models/maintenancier.dart';
import '../services/api_service.dart';
import 'carte_screen.dart';
import 'liste_screen.dart';

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  int onglet = 0;
  bool chargement = true;
  List<Maintenancier> maintenanciers = listeMaintenanciers;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final List<Maintenancier> liste =
    await ApiService.chargerMaintenanciers();
    if (!mounted) return;
    setState(() {
      maintenanciers = liste;
      chargement = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: chargement
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
        index: onglet,
        children: [
          ListeScreen(maintenanciers: maintenanciers),
          CarteScreen(maintenanciers: maintenanciers),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: onglet,
        onDestinationSelected: (int index) {
          setState(() {
            onglet = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Liste'),
          NavigationDestination(icon: Icon(Icons.map), label: 'Carte'),
        ],
      ),
    );
  }
}