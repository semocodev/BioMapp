import 'package:drift/drift.dart';

import '../domain/enums.dart';

/// A single logged sighting of a plant or insect, anywhere — not limited to
/// one place.
///
/// [taxonRank] and [confirmedSpeciesId] stay unused (null) in v1 — they
/// exist now so a v2 computer-vision identification pipeline can populate
/// them without a schema migration.
@DataClassName('Observation')
class Observations extends Table {
  IntColumn get id => integer().autoIncrement()();

  BlobColumn get photo => blob()();

  TextColumn get userDescription => text()();

  TextColumn get userLatinName => text().nullable()();

  TextColumn get domainHint => textEnum<DomainHint>().nullable()();

  TextColumn get taxonRank => textEnum<TaxonRank>().nullable()();

  /// Free-text place label (e.g. "maceta norte", "Parque del Retiro").
  TextColumn get location => text().nullable()();

  /// GPS coordinates captured at observation time, independent of
  /// [location]'s free-text label — either or both may be set.
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();

  /// Points at a row in [SpeciesSuggestions] once the user confirms one.
  /// Not declared as a foreign key: [SpeciesSuggestions] already references
  /// back to its owning observation, and drift doesn't support the
  /// resulting circular constraint. Always null in v1.
  IntColumn get confirmedSpeciesId => integer().nullable()();

  /// The observation's own date (defaults to now, user-editable — e.g. when
  /// logging a sighting a day late).
  DateTimeColumn get createdAt => dateTime()();

  /// Last time this row was written. Always set by the repository, never by
  /// the user.
  DateTimeColumn get updatedAt => dateTime()();
}

/// A candidate identification for an [Observations] row. Empty in v1 — will
/// be populated by CV providers (Pl@ntNet, Kindwise, ...) in v2.
@DataClassName('SpeciesSuggestion')
class SpeciesSuggestions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get observationId => integer().references(Observations, #id)();

  TextColumn get scientificName => text()();

  TextColumn get commonName => text().nullable()();

  RealColumn get confidenceScore => real().nullable()();

  TextColumn get source => textEnum<SuggestionSource>()();
}
