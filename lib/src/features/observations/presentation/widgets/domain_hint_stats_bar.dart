import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../domain/enums.dart';
import 'domain_hint_icon.dart';

/// Counts observations per [DomainHint], folding legacy rows with no tag
/// (null, from before the selector was required) into [DomainHint.unknown].
Map<DomainHint, int> countByDomainHint(List<Observation> observations) {
  final counts = {for (final option in DomainHint.values) option: 0};
  for (final observation in observations) {
    final key = observation.domainHint ?? DomainHint.unknown;
    counts[key] = counts[key]! + 1;
  }
  return counts;
}

/// Horizontal strip of per-category counts, shown at the top of the
/// observations list so the totals are the first thing seen on launch.
class DomainHintStatsBar extends StatelessWidget {
  const DomainHintStatsBar({required this.observations, super.key});

  final List<Observation> observations;

  @override
  Widget build(BuildContext context) {
    final counts = countByDomainHint(observations);

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: DomainHint.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final option = DomainHint.values[index];
          return _StatChip(domainHint: option, count: counts[option]!);
        },
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.domainHint, required this.count});

  final DomainHint domainHint;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 76,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: count == 0
            ? colorScheme.surfaceContainerHighest
            : colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          DomainHintIcon(domainHint: domainHint, size: 18),
          Text('$count', style: Theme.of(context).textTheme.titleMedium),
          Text(
            domainHintLabel(domainHint),
            style: Theme.of(context).textTheme.labelSmall,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
