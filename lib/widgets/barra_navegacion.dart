
import 'package:flutter/material.dart';

class BarraNavegacion extends StatelessWidget {
  final int indice;
  final Function(int) onCambiar;

  const BarraNavegacion({
    super.key,
    required this.indice,
    required this.onCambiar,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: indice,
      onDestinationSelected: onCambiar,
      backgroundColor: const Color(0xFF1E293B),
      indicatorColor: const Color(0xFF334155),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Inicio',
        ),
        NavigationDestination(
          icon: Icon(Icons.task_alt),
          label: 'Tareas',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: 'Ajustes',
        ),
      ],
    );
  }
}
