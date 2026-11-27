
import 'package:flutter/material.dart';

class ConfiguracionScreen extends StatelessWidget {
  const ConfiguracionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Configuración',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            _opcion(
              Icons.notifications_outlined,
              'Notificaciones',
              'Recordatorios de tareas',
            ),
            _opcion(
              Icons.palette_outlined,
              'Apariencia',
              'Personalización de la interfaz',
            ),
            _opcion(
              Icons.cloud_outlined,
              'Sincronización',
              'Conexión con Firebase',
            ),
            _opcion(
              Icons.info_outline,
              'Acerca de',
              'Gestor de Tareas v1.0',
            ),
          ],
        ),
      ),
    );
  }

  Widget _opcion(IconData icono, String titulo, String descripcion) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icono, color: const Color(0xFF38BDF8)),
        title: Text(
          titulo,
          style: const TextStyle(color: Colors.white),
        ),
        subtitle: Text(
          descripcion,
          style: const TextStyle(color: Colors.white54),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.white54,
        ),
      ),
    );
  }
}
