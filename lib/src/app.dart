import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/observations/data/database.dart';
import 'features/observations/data/observation_repository.dart';
import 'routing/app_router.dart';

class BioMappApp extends StatefulWidget {
  const BioMappApp({super.key, this.repository});

  /// Overrides the default drift-backed repository. Widget tests use this to
  /// inject an in-memory database instead of the real platform one (which
  /// needs `path_provider`/wasm plumbing unavailable in a plain test run).
  final ObservationRepository? repository;

  @override
  State<BioMappApp> createState() => _BioMappAppState();
}

class _BioMappAppState extends State<BioMappApp> {
  late final ObservationRepository _repository =
      widget.repository ?? DriftObservationRepository(AppDatabase());
  late final GoRouter _router = createAppRouter(_repository);

  @override
  void dispose() {
    _repository.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BioMapp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
