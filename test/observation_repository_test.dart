import 'dart:typed_data';

import 'package:biomapp/src/features/observations/data/database.dart';
import 'package:biomapp/src/features/observations/data/observation_repository.dart';
import 'package:biomapp/src/features/observations/domain/enums.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ObservationRepository repository;

  setUp(() {
    repository = DriftObservationRepository(
      AppDatabase(NativeDatabase.memory()),
    );
  });

  tearDown(() => repository.close());

  test('adding an observation makes it appear in watchAll', () async {
    final id = await repository.addObservation(
      photo: Uint8List.fromList(const [1, 2, 3]),
      userDescription: 'Tomate cherry en flor',
      userLatinName: 'Solanum lycopersicum',
      location: 'maceta norte',
      createdAt: DateTime(2026, 5, 1),
    );

    final all = await repository.watchAll().first;

    expect(all, hasLength(1));
    expect(all.single.id, id);
    expect(all.single.userDescription, 'Tomate cherry en flor');
    expect(all.single.domainHint, isNull);
    // v2-only fields stay unset in v1, per the data model contract.
    expect(all.single.taxonRank, isNull);
    expect(all.single.confirmedSpeciesId, isNull);
  });

  test('domainHint is tagged manually and persists', () async {
    final id = await repository.addObservation(
      photo: Uint8List.fromList(const [1]),
      userDescription: 'Mariquita',
      createdAt: DateTime(2026, 5, 1),
      domainHint: DomainHint.insect,
    );

    final stored = await repository.watchById(id).first;
    expect(stored!.domainHint, DomainHint.insect);

    await repository.updateObservation(
      id,
      userDescription: 'Mariquita',
      createdAt: DateTime(2026, 5, 1),
      domainHint: DomainHint.plant,
    );

    final updated = await repository.watchById(id).first;
    expect(updated!.domainHint, DomainHint.plant);
  });

  test(
    'GPS coordinates are captured and persist independently of location',
    () async {
      final id = await repository.addObservation(
        photo: Uint8List.fromList(const [1]),
        userDescription: 'Ardilla roja',
        createdAt: DateTime(2026, 5, 1),
        latitude: 41.6523,
        longitude: -4.7245,
      );

      final stored = await repository.watchById(id).first;
      expect(stored!.latitude, 41.6523);
      expect(stored.longitude, -4.7245);
      expect(stored.location, isNull);
    },
  );

  test('updating an observation changes its fields but keeps its id', () async {
    final id = await repository.addObservation(
      photo: Uint8List.fromList(const [1]),
      userDescription: 'Bicho sin identificar',
      createdAt: DateTime(2026, 5, 1),
    );

    await repository.updateObservation(
      id,
      userDescription: 'Mariquita de siete puntos',
      userLatinName: 'Coccinella septempunctata',
      createdAt: DateTime(2026, 5, 2),
    );

    final updated = await repository.watchById(id).first;

    expect(updated!.id, id);
    expect(updated.userDescription, 'Mariquita de siete puntos');
    expect(updated.userLatinName, 'Coccinella septempunctata');
    expect(updated.createdAt, DateTime(2026, 5, 2));
  });

  test('updating without a new photo keeps the existing one', () async {
    final original = Uint8List.fromList(const [9, 9, 9]);
    final id = await repository.addObservation(
      photo: original,
      userDescription: 'Planta',
      createdAt: DateTime(2026, 5, 1),
    );

    await repository.updateObservation(
      id,
      userDescription: 'Planta (editada)',
      createdAt: DateTime(2026, 5, 1),
    );

    final updated = await repository.watchById(id).first;
    expect(updated!.photo, original);
  });

  test('deleting an observation removes it', () async {
    final id = await repository.addObservation(
      photo: Uint8List.fromList(const [1]),
      userDescription: 'Temporal',
      createdAt: DateTime(2026, 5, 1),
    );

    await repository.deleteObservation(id);

    expect(await repository.watchById(id).first, isNull);
  });

  test('suggestedSpecies stays empty in v1', () async {
    final id = await repository.addObservation(
      photo: Uint8List.fromList(const [1]),
      userDescription: 'Planta',
      createdAt: DateTime(2026, 5, 1),
    );

    expect(await repository.getSuggestions(id), isEmpty);
  });
}
