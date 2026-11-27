
import 'package:flutter/material.dart';
import '../models/tarea.dart';
import '../services/tareas_service.dart';
import '../services/notificaciones_service.dart';


class FormularioTarea extends StatefulWidget {
  final Tarea? tarea;

  const FormularioTarea({super.key, this.tarea});

  @override
  State<FormularioTarea> createState() => _FormularioTareaState();
}

class _FormularioTareaState extends State<FormularioTarea> {
  final tituloController = TextEditingController();
  final descripcionController = TextEditingController();

  String categoria = 'Personal';
  DateTime fecha = DateTime.now();

  final categorias = [
    'Personal',
    'Estudio',
    'Trabajo',
    'Otros',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.tarea != null) {
      tituloController.text = widget.tarea!.titulo;
      descripcionController.text = widget.tarea!.descripcion;
      categoria = widget.tarea!.categoria;
      fecha = widget.tarea!.fecha;
    }
  }

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  Future<void> seleccionarFecha() async {
    final seleccion = await showDatePicker(
      context: context,
      initialDate: fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark(),
          child: child!,
        );
      },
    );

    if (seleccion != null) {
      setState(() {
        fecha = seleccion;
      });
    }
  }

  
Future<void> guardarTarea() async {
  if (tituloController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ingresa un título para la tarea')),
    );
    return;
  }

  final tarea = Tarea(
    id: widget.tarea?.id ??
        DateTime.now().microsecondsSinceEpoch.toString(),
    titulo: tituloController.text.trim(),
    descripcion: descripcionController.text.trim(),
    categoria: categoria,
    fecha: fecha,
    completada: widget.tarea?.completada ?? false,
  );

  if (widget.tarea == null) {
    await tareasService.agregarTarea(tarea);
  } else {
    await tareasService.actualizarTarea(tarea);
  }

  if (tarea.completada) {
    await NotificacionesService.cancelar(tarea.id);
  } else {
    await NotificacionesService.programar(tarea);
  }

  if (!mounted) return;

  Navigator.pop(context);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101827),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101827),
        foregroundColor: Colors.white,
        title: Text(
          widget.tarea == null ? 'Nueva tarea' : 'Editar tarea',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Título de la tarea',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: tituloController,
              style: const TextStyle(color: Colors.white),
              decoration: _decoracion('Ej. Estudiar Flutter'),
            ),

            const SizedBox(height: 20),

            const Text(
              'Descripción',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descripcionController,
              maxLines: 4,
              style: const TextStyle(color: Colors.white),
              decoration: _decoracion('Describe tu actividad'),
            ),

            const SizedBox(height: 20),

            const Text(
              'Categoría',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: categoria,
              dropdownColor: const Color(0xFF1E293B),
              style: const TextStyle(color: Colors.white),
              decoration: _decoracion('Seleccionar categoría'),
              items: categorias.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat),
                );
              }).toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() {
                    categoria = valor;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Fecha de vencimiento',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: seleccionarFecha,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  '${fecha.day}/${fecha.month}/${fecha.year}',
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: guardarTarea,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38BDF8),
                  foregroundColor: Colors.black,
                ),
                child: const Text(
                  'Guardar tarea',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoracion(String texto) {
    return InputDecoration(
      hintText: texto,
      hintStyle: const TextStyle(color: Colors.white38),
      filled: true,
      fillColor: const Color(0xFF1E293B),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
