import 'dart:typed_data';

import 'package:biomapp/src/app.dart';
import 'package:biomapp/src/features/observations/data/database.dart';
import 'package:biomapp/src/features/observations/data/observation_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Minimal valid 1x1 transparent PNG — Image.memory needs real image bytes to
// decode, unlike the repository-only tests which never render one.
final _testPngBytes = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

// Each test opens its own in-memory repository and explicitly awaits
// repository.close() at the end of the test body (not in tearDown — drift's
// watch queries use a Timer.run() to hand off their first emission, and
// flutter_test's "no pending timers" check runs before tearDown gets a
// chance to drain it).

void main() {
  testWidgets('shows the empty state with no observations', (tester) async {
    final repository = DriftObservationRepository(
      AppDatabase(NativeDatabase.memory()),
    );

    await tester.pumpWidget(BioMappApp(repository: repository));
    await tester.pumpAndSettle();

    expect(
      find.text('Aún no hay observaciones. Pulsa "+" para añadir una.'),
      findsOneWidget,
    );

    await repository.close();
  });

  testWidgets('opens the add-observation form from the list', (tester) async {
    final repository = DriftObservationRepository(
      AppDatabase(NativeDatabase.memory()),
    );

    await tester.pumpWidget(BioMappApp(repository: repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Nueva observación'), findsOneWidget);
    expect(find.text('Descripción'), findsOneWidget);
    // The list screen's stats bar also renders every category label, so
    // check the form's own chip widgets rather than label text.
    expect(find.byType(ChoiceChip), findsNWidgets(6));

    await repository.close();
  });

  testWidgets('lists an observation added directly through the repository', (
    tester,
  ) async {
    final repository = DriftObservationRepository(
      AppDatabase(NativeDatabase.memory()),
    );
    await repository.addObservation(
      photo: _testPngBytes,
      userDescription: 'Tomate cherry en flor',
      createdAt: DateTime(2026, 5, 1),
    );

    await tester.pumpWidget(BioMappApp(repository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Tomate cherry en flor'), findsOneWidget);

    await repository.close();
  });

  testWidgets('opens the map from the drawer menu', (tester) async {
    final repository = DriftObservationRepository(
      AppDatabase(NativeDatabase.memory()),
    );

    await tester.pumpWidget(BioMappApp(repository: repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mapa'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Mapa'), findsOneWidget);
    // No observation has GPS coordinates yet, so no map tiles are fetched.
    expect(
      find.textContaining('Aún no hay observaciones con ubicación GPS'),
      findsOneWidget,
    );

    await repository.close();
  });
}
