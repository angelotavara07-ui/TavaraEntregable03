
import 'package:flutter/material.dart';
import '../services/tareas_service.dart';
import '../widgets/tarjeta_tarea.dart';
import 'formulario_tarea.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tareasService,
      builder: (context, child) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '¡Hola!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Organiza tus actividades de hoy.',
                  style: TextStyle(color: Colors.white60),
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    _resumen(
                      'Pendientes',
                      tareasService.pendientes,
                      Colors.orange,
                    ),
                    const SizedBox(width: 12),
                    _resumen(
                      'Completadas',
                      tareasService.completadas,
                      Colors.green,
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Text(
                  'Mis tareas recientes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                Expanded(
                  child: tareasService.tareas.isEmpty
                      ? const Center(
                          child: Text(
                            'Todavía no tienes tareas.\n¡Agrega tu primera actividad!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white54),
                          ),
                        )
                      : ListView(
                          children: tareasService.tareas
                              .take(3)
                              .map((tarea) {
                            return TarjetaTarea(
                              tarea: tarea,
                              onEditar: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => FormularioTarea(
                                      tarea: tarea,
                                    ),
                                  ),
                                );
                              },
                              onEliminar: () {
                                tareasService.eliminarTarea(tarea.id);
                              },
                              onCambiarEstado: () {
                                tareasService.cambiarEstado(tarea);
                              },
                            );
                          }).toList(),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _resumen(String titulo, int cantidad, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$cantidad',
              style: TextStyle(
                color: color,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              titulo,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
