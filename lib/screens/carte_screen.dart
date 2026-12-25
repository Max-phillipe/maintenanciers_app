import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import '../models/maintenancier.dart';
import 'detail_screen.dart';

const Color _bleu = Color(0xFF1D4ED8);

class CarteScreen extends StatelessWidget {
  final List<Maintenancier> maintenanciers;

  const CarteScreen({super.key, required this.maintenanciers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _bleu,
        foregroundColor: Colors.white,
        title: const Text(
          'Carte',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(7.180, 2.029),
          initialZoom: 12,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.maintenanciers_app',
          ),
          MarkerLayer(
            markers: maintenanciers.map((m) {
              return Marker(
                point: LatLng(m.latitude, m.longitude),
                width: 44,
                height: 44,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(maintenancier: m),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.location_on,
                    color: _bleu,
                    size: 44,
                  ),
                ),
              );
            }).toList(),
          ),
          SimpleAttributionLayer(
            builder: (context) => const Text('OpenStreetMap contributors'),
          ),
        ],
      ),
    );
  }
}