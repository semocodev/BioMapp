import 'package:flutter/material.dart';

import '../../domain/enums.dart';

/// Human-readable label for a [DomainHint], shared by the selector and the
/// list/detail badges so they never drift apart.
String domainHintLabel(DomainHint? domainHint) => switch (domainHint) {
  DomainHint.plant => 'Planta',
  DomainHint.insect => 'Insecto',
  DomainHint.fungus => 'Hongo',
  DomainHint.reptile => 'Reptil',
  DomainHint.mammal => 'Mamífero',
  DomainHint.unknown => 'Sin clasificar',
  null => 'Sin clasificar',
};

/// Small icon badge for an observation's manually-tagged [DomainHint].
/// Falls back to an emoji glyph for kingdoms with no fitting Material icon.
class DomainHintIcon extends StatelessWidget {
  const DomainHintIcon({required this.domainHint, super.key, this.size = 20});

  final DomainHint? domainHint;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tooltip = domainHintLabel(domainHint);
    final color = Theme.of(context).colorScheme.primary;

    final Widget glyph = switch (domainHint) {
      DomainHint.plant => Icon(Icons.local_florist, size: size, color: color),
      DomainHint.insect => Icon(Icons.bug_report, size: size, color: color),
      DomainHint.mammal => Icon(Icons.pets, size: size, color: color),
      DomainHint.fungus => Text('🍄', style: TextStyle(fontSize: size)),
      DomainHint.reptile => Text('🦎', style: TextStyle(fontSize: size)),
      DomainHint.unknown ||
      null => Icon(Icons.help_outline, size: size, color: color),
    };

    return Tooltip(message: tooltip, child: glyph);
  }
}
