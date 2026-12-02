import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/database.dart';
import '../data/observation_repository.dart';
import 'widgets/app_drawer.dart';
import 'widgets/domain_hint_icon.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({
    required this.repository,
    required this.onTapObservation,
    super.key,
  });

  final ObservationRepository repository;
  final ValueChanged<Observation> onTapObservation;

  // Roughly centers mainland Spain (Canary/Balearic islands fall outside the
  // initial view — the map is pannable/zoomable to reach them).
  static const _spainCenter = LatLng(40.2, -3.7);
  static const _spainInitialZoom = 5.3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa')),
      drawer: const AppDrawer(currentRoute: '/map'),
      body: StreamBuilder<List<Observation>>(
        stream: repository.watchAll(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final located = snapshot.data!
              .where((o) => o.latitude != null && o.longitude != null)
              .toList();

          if (located.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aún no hay observaciones con ubicación GPS.\n'
                  'Captúrala al añadir una observación.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return FlutterMap(
            options: const MapOptions(
              initialCenter: _spainCenter,
              initialZoom: _spainInitialZoom,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.semocodev.biomapp',
              ),
              MarkerLayer(
                markers: [
                  for (final observation in located)
                    Marker(
                      point: LatLng(
                        observation.latitude!,
                        observation.longitude!,
                      ),
                      width: 36,
                      height: 36,
                      child: GestureDetector(
                        onTap: () => onTapObservation(observation),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 4),
                            ],
                          ),
                          child: DomainHintIcon(
                            domainHint: observation.domainHint,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    'OpenStreetMap contributors',
                    onTap: () => launchUrl(
                      Uri.parse('https://www.openstreetmap.org/copyright'),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
