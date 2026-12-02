import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../data/observation_repository.dart';
import 'widgets/app_drawer.dart';
import 'widgets/domain_hint_icon.dart';
import 'widgets/domain_hint_stats_bar.dart';

class ObservationsListScreen extends StatelessWidget {
  const ObservationsListScreen({
    required this.repository,
    required this.onTapObservation,
    required this.onAddPressed,
    super.key,
  });

  final ObservationRepository repository;
  final ValueChanged<Observation> onTapObservation;
  final VoidCallback onAddPressed;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat.yMMMd();

    return Scaffold(
      appBar: AppBar(title: const Text('BioMapp')),
      drawer: const AppDrawer(currentRoute: '/'),
      body: StreamBuilder<List<Observation>>(
        stream: repository.watchAll(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final observations = snapshot.data!;

          return Column(
            children: [
              DomainHintStatsBar(observations: observations),
              const Divider(height: 1),
              Expanded(
                child: observations.isEmpty
                    ? const Center(
                        child: Text(
                          'Aún no hay observaciones. Pulsa "+" para añadir una.',
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: observations.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final observation = observations[index];
                          return Card(
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.memory(
                                  observation.photo,
                                  width: 48,
                                  height: 48,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                observation.userLatinName ??
                                    observation.userDescription,
                              ),
                              subtitle: Text(
                                dateFormat.format(observation.createdAt),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  DomainHintIcon(
                                    domainHint: observation.domainHint,
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                              onTap: () => onTapObservation(observation),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddPressed,
        child: const Icon(Icons.add),
      ),
    );
  }
}
