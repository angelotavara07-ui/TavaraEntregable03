
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarea.dart';

class TareasService extends ChangeNotifier {
  final List<Tarea> _tareas = [];

  List<Tarea> get tareas => List.unmodifiable(_tareas);

  Future<void> cargarTareas() async {
    final prefs = await SharedPreferences.getInstance();
    final datos = prefs.getString('tareas');

    if (datos != null) {
      final lista = jsonDecode(datos);

      _tareas.clear();

      for (var item in lista) {
        _tareas.add(
          Tarea(
            id: item['id'],
            titulo: item['titulo'],
            descripcion: item['descripcion'],
            categoria: item['categoria'],
            fecha: DateTime.parse(item['fecha']),
            completada: item['completada'],
          ),
        );
      }
    }

    notifyListeners();
  }

  Future<void> guardarDatos() async {
    final prefs = await SharedPreferences.getInstance();

    final datos = _tareas.map((tarea) {
      return {
        'id': tarea.id,
        'titulo': tarea.titulo,
        'descripcion': tarea.descripcion,
        'categoria': tarea.categoria,
        'fecha': tarea.fecha.toIso8601String(),
        'completada': tarea.completada,
      };
    }).toList();

    await prefs.setString('tareas', jsonEncode(datos));
  }

  Future<void> agregarTarea(Tarea tarea) async {
    _tareas.add(tarea);
    await guardarDatos();
    notifyListeners();
  }

  Future<void> actualizarTarea(Tarea tarea) async {
    int indice = _tareas.indexWhere((t) => t.id == tarea.id);

    if (indice != -1) {
      _tareas[indice] = tarea;
      await guardarDatos();
      notifyListeners();
    }
  }

  Future<void> eliminarTarea(String id) async {
    _tareas.removeWhere((t) => t.id == id);
    await guardarDatos();
    notifyListeners();
  }

  Future<void> cambiarEstado(Tarea tarea) async {
    tarea.completada = !tarea.completada;
    await guardarDatos();
    notifyListeners();
  }

  int get pendientes =>
      _tareas.where((t) => !t.completada).length;

  int get completadas =>
      _tareas.where((t) => t.completada).length;
}

final tareasService = TareasService();
