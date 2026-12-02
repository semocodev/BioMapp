import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

// Required in scope for the generated database.g.dart part file — part
// files only see the imports declared in the file that `part`s them in,
// not the ones tables.dart pulls in.
// ignore: unused_import
import '../domain/enums.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Observations, SpeciesSuggestions])
class AppDatabase extends _$AppDatabase {
  /// [executor] lets tests open an in-memory database instead of the real
  /// platform-specific one (native SQLite / web wasm) that [driftDatabase]
  /// picks by default.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'biomapp'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(observations, observations.latitude);
        await m.addColumn(observations, observations.longitude);
      }
    },
  );
}
