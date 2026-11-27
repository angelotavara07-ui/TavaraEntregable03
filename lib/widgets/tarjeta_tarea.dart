
import 'package:flutter/material.dart';
import '../models/tarea.dart';

class TarjetaTarea extends StatelessWidget {
  final Tarea tarea;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;
  final VoidCallback onCambiarEstado;

  const TarjetaTarea({
    super.key,
    required this.tarea,
    required this.onEditar,
    required this.onEliminar,
    required this.onCambiarEstado,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Checkbox(
              value: tarea.completada,
              onChanged: (_) => onCambiarEstado(),
              activeColor: const Color(0xFF38BDF8),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tarea.titulo,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      decoration: tarea.completada
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tarea.categoria,
                    style: const TextStyle(
                      color: Color(0xFF38BDF8),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '${tarea.fecha.day}/${tarea.fecha.month}/${tarea.fecha.year}',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onEditar,
              icon: const Icon(Icons.edit, color: Colors.white70),
            ),
            IconButton(
              onPressed: onEliminar,
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }
}
