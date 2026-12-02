import 'dart:typed_data';

import 'package:biomapp/src/features/observations/data/database.dart';
import 'package:biomapp/src/features/observations/domain/enums.dart';
import 'package:biomapp/src/features/observations/presentation/widgets/domain_hint_stats_bar.dart';
import 'package:flutter_test/flutter_test.dart';

Observation _observation({required int id, DomainHint? domainHint}) {
  final now = DateTime(2026, 1, 1);
  return Observation(
    id: id,
    photo: Uint8List(0),
    userDescription: 'test',
    domainHint: domainHint,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  test(
    'counts observations per category, all categories present even at zero',
    () {
      final counts = countByDomainHint([
        _observation(id: 1, domainHint: DomainHint.plant),
        _observation(id: 2, domainHint: DomainHint.plant),
        _observation(id: 3, domainHint: DomainHint.insect),
      ]);

      expect(counts[DomainHint.plant], 2);
      expect(counts[DomainHint.insect], 1);
      expect(counts[DomainHint.fungus], 0);
      expect(counts[DomainHint.reptile], 0);
      expect(counts[DomainHint.mammal], 0);
      expect(counts[DomainHint.unknown], 0);
      expect(counts.length, DomainHint.values.length);
    },
  );

  test('a missing (legacy null) tag folds into unknown', () {
    final counts = countByDomainHint([_observation(id: 1, domainHint: null)]);

    expect(counts[DomainHint.unknown], 1);
  });

  test('empty list yields all-zero counts', () {
    final counts = countByDomainHint([]);

    expect(counts.values.every((count) => count == 0), isTrue);
  });
}
