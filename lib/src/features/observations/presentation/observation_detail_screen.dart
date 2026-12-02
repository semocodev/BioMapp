import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/database.dart';
import '../data/observation_repository.dart';
import 'widgets/domain_hint_icon.dart';

class ObservationDetailScreen extends StatelessWidget {
  const ObservationDetailScreen({
    required this.observationId,
    required this.repository,
    required this.onEditPressed,
    required this.onDeleted,
    super.key,
  });

  final int observationId;
  final ObservationRepository repository;
  final VoidCallback onEditPressed;
  final VoidCallback onDeleted;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Borrar observación'),
        content: const Text('Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await repository.deleteObservation(observationId);
      onDeleted();
    }
  }

  Future<void> _openInMaps(double latitude, double longitude) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat.yMMMMd();

    return StreamBuilder<Observation?>(
      stream: repository.watchById(observationId),
      builder: (context, snapshot) {
        final observation = snapshot.data;

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (observation == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('No encontrada')),
            body: const Center(child: Text('Esta observación ya no existe.')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(dateFormat.format(observation.createdAt)),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: onEditPressed,
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => _confirmDelete(context),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  observation.photo,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  DomainHintIcon(domainHint: observation.domainHint, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    domainHintLabel(observation.domainHint),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (observation.userLatinName != null) ...[
                Text(
                  observation.userLatinName!,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Text(
                observation.userDescription,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              if (observation.location != null)
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 18),
                    const SizedBox(width: 4),
                    Text(observation.location!),
                  ],
                ),
              if (observation.latitude != null && observation.longitude != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: InkWell(
                    onTap: () => _openInMaps(
                      observation.latitude!,
                      observation.longitude!,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.my_location, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          '${observation.latitude!.toStringAsFixed(5)}, '
                          '${observation.longitude!.toStringAsFixed(5)} · ver en mapa',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
