import 'package:drift/drift.dart';

import '../domain/enums.dart';
import 'database.dart';

/// Persists and queries biodiversity observations.
///
/// Backed by a local drift/SQLite database today; the surface stays narrow
/// so a future remote-synced implementation can swap in without touching
/// the UI layer.
abstract class ObservationRepository {
  Stream<List<Observation>> watchAll();
  Stream<Observation?> watchById(int id);

  /// Always empty in v1 — wired up now so the UI and schema don't need
  /// changes when v2 starts populating suggestions.
  Future<List<SpeciesSuggestion>> getSuggestions(int observationId);

  Future<int> addObservation({
    required Uint8List photo,
    required String userDescription,
    String? userLatinName,
    String? location,
    double? latitude,
    double? longitude,
    required DateTime createdAt,
    DomainHint? domainHint,
  });

  Future<void> updateObservation(
    int id, {
    Uint8List? photo,
    required String userDescription,
    String? userLatinName,
    String? location,
    double? latitude,
    double? longitude,
    required DateTime createdAt,
    DomainHint? domainHint,
  });

  Future<void> deleteObservation(int id);

  Future<void> close();
}

class DriftObservationRepository implements ObservationRepository {
  DriftObservationRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Observation>> watchAll() {
    return (_db.select(
      _db.observations,
    )..orderBy([(o) => OrderingTerm.desc(o.createdAt)])).watch();
  }

  @override
  Stream<Observation?> watchById(int id) {
    return (_db.select(
      _db.observations,
    )..where((o) => o.id.equals(id))).watchSingleOrNull();
  }

  @override
  Future<List<SpeciesSuggestion>> getSuggestions(int observationId) {
    return (_db.select(
      _db.speciesSuggestions,
    )..where((s) => s.observationId.equals(observationId))).get();
  }

  @override
  Future<int> addObservation({
    required Uint8List photo,
    required String userDescription,
    String? userLatinName,
    String? location,
    double? latitude,
    double? longitude,
    required DateTime createdAt,
    DomainHint? domainHint,
  }) {
    return _db
        .into(_db.observations)
        .insert(
          ObservationsCompanion.insert(
            photo: photo,
            userDescription: userDescription,
            userLatinName: Value(userLatinName),
            location: Value(location),
            latitude: Value(latitude),
            longitude: Value(longitude),
            createdAt: createdAt,
            updatedAt: DateTime.now(),
            domainHint: Value(domainHint),
          ),
        );
  }

  @override
  Future<void> updateObservation(
    int id, {
    Uint8List? photo,
    required String userDescription,
    String? userLatinName,
    String? location,
    double? latitude,
    double? longitude,
    required DateTime createdAt,
    DomainHint? domainHint,
  }) {
    return (_db.update(_db.observations)..where((o) => o.id.equals(id))).write(
      ObservationsCompanion(
        photo: photo == null ? const Value.absent() : Value(photo),
        userDescription: Value(userDescription),
        userLatinName: Value(userLatinName),
        location: Value(location),
        latitude: Value(latitude),
        longitude: Value(longitude),
        createdAt: Value(createdAt),
        updatedAt: Value(DateTime.now()),
        domainHint: Value(domainHint),
      ),
    );
  }

  @override
  Future<void> deleteObservation(int id) {
    return (_db.delete(_db.observations)..where((o) => o.id.equals(id))).go();
  }

  @override
  Future<void> close() => _db.close();
}
