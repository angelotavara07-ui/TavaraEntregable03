
import 'package:flutter/material.dart';
import '../services/tareas_service.dart';
import '../widgets/tarjeta_tarea.dart';
import 'formulario_tarea.dart';

class TareasScreen extends StatefulWidget {
  const TareasScreen({super.key});

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {
  String filtroEstado = 'Todas';
  String filtroCategoria = 'Todas';
  bool ordenarAscendente = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tareasService,
      builder: (context, child) {
        var listaTareas = tareasService.tareas.where((tarea) {
          bool estadoCorrecto = true;
          bool categoriaCorrecta = true;

          if (filtroEstado == 'Pendientes') {
            estadoCorrecto = !tarea.completada;
          } else if (filtroEstado == 'Completadas') {
            estadoCorrecto = tarea.completada;
          }

          if (filtroCategoria != 'Todas') {
            categoriaCorrecta = tarea.categoria == filtroCategoria;
          }

          return estadoCorrecto && categoriaCorrecta;
        }).toList();

        listaTareas.sort((a, b) {
          if (ordenarAscendente) {
            return a.fecha.compareTo(b.fecha);
          } else {
            return b.fecha.compareTo(a.fecha);
          }
        });

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Mis tareas',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${listaTareas.length} de ${tareasService.tareas.length} tareas',
                  style: const TextStyle(color: Colors.white60),
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  initialValue: filtroEstado,
                  decoration: const InputDecoration(
                    labelText: 'Filtrar por estado',
                    border: OutlineInputBorder(),
                  ),
                  dropdownColor: const Color(0xFF1E293B),
                  items: ['Todas', 'Pendientes', 'Completadas']
                      .map((estado) {
                    return DropdownMenuItem(
                      value: estado,
                      child: Text(estado),
                    );
                  }).toList(),
                  onChanged: (valor) {
                    setState(() {
                      filtroEstado = valor!;
                    });
                  },
                ),

                const SizedBox(height: 12),

                DropdownButtonFormField<String>(
                  initialValue: filtroCategoria,
                  decoration: const InputDecoration(
                    labelText: 'Filtrar por categoría',
                    border: OutlineInputBorder(),
                  ),
                  dropdownColor: const Color(0xFF1E293B),
                  items: [
                    'Todas',
                    'Personal',
                    'Estudio',
                    'Trabajo',
                    'Otros',
                  ].map((categoria) {
                    return DropdownMenuItem(
                      value: categoria,
                      child: Text(categoria),
                    );
                  }).toList(),
                  onChanged: (valor) {
                    setState(() {
                      filtroCategoria = valor!;
                    });
                  },
                ),

                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        ordenarAscendente = !ordenarAscendente;
                      });
                    },
                    icon: Icon(
                      ordenarAscendente
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                    ),
                    label: Text(
                      ordenarAscendente
                          ? 'Fecha más próxima'
                          : 'Fecha más lejana',
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Expanded(
                  child: listaTareas.isEmpty
                      ? const Center(
                          child: Text(
                            'No se encontraron tareas.',
                            style: TextStyle(color: Colors.white54),
                          ),
                        )
                      : ListView.builder(
                          itemCount: listaTareas.length,
                          itemBuilder: (context, index) {
                            final tarea = listaTareas[index];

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
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
