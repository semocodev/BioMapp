import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/observations/data/database.dart';
import '../features/observations/data/observation_repository.dart';
import '../features/observations/presentation/add_edit_observation_screen.dart';
import '../features/observations/presentation/map_screen.dart';
import '../features/observations/presentation/observation_detail_screen.dart';
import '../features/observations/presentation/observations_list_screen.dart';

/// Builds a fresh [GoRouter] wired to [repository]. A factory (rather than a
/// shared singleton) keeps navigation state isolated per [BioMappApp]
/// instance, which matters for widget tests that pump the app more than
/// once.
GoRouter createAppRouter(ObservationRepository repository) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => ObservationsListScreen(
          repository: repository,
          onTapObservation: (observation) =>
              context.push('/observations/${observation.id}'),
          onAddPressed: () => context.push('/observations/new'),
        ),
      ),
      GoRoute(
        path: '/map',
        builder: (context, state) => MapScreen(
          repository: repository,
          onTapObservation: (observation) =>
              context.push('/observations/${observation.id}'),
        ),
      ),
      GoRoute(
        path: '/observations/new',
        builder: (context, state) => AddEditObservationScreen(
          repository: repository,
          onSaved: () => context.pop(),
        ),
      ),
      GoRoute(
        path: '/observations/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ObservationDetailScreen(
            observationId: id,
            repository: repository,
            onEditPressed: () => context.push('/observations/$id/edit'),
            onDeleted: () => context.go('/'),
          );
        },
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return StreamBuilder<Observation?>(
                stream: repository.watchById(id),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Scaffold(
                      body: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return AddEditObservationScreen(
                    repository: repository,
                    existing: snapshot.data,
                    onSaved: () => context.pop(),
                  );
                },
              );
            },
          ),
        ],
      ),
    ],
  );
}
