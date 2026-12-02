import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Menu shared by the app's top-level sections (observations list, map).
class AppDrawer extends StatelessWidget {
  const AppDrawer({required this.currentRoute, super.key});

  final String currentRoute;

  static const _routes = ['/', '/map'];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _routes.indexOf(currentRoute);

    return NavigationDrawer(
      selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
      onDestinationSelected: (index) {
        Navigator.of(context).pop();
        final route = _routes[index];
        if (route != currentRoute) context.go(route);
      },
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text('BioMapp', style: Theme.of(context).textTheme.titleLarge),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.list_alt_outlined),
          label: Text('Observaciones'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.map_outlined),
          label: Text('Mapa'),
        ),
      ],
    );
  }
}
