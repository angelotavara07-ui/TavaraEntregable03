
class Tarea {
  String id;
  String titulo;
  String descripcion;
  String categoria;
  DateTime fecha;
  bool completada;

  Tarea({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.fecha,
    this.completada = false,
  });
}
