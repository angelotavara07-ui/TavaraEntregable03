
import 'package:flutter/material.dart';
import 'services/tareas_service.dart';
import 'screens/inicio.dart';
import 'screens/tareas.dart';
import 'screens/configuracion.dart';
import 'screens/formulario_tarea.dart';
import 'widgets/barra_navegacion.dart';
import 'services/notificaciones_service.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await tareasService.cargarTareas();
  await NotificacionesService.inicializar();
  runApp(const GestorTareasApp());
}

class GestorTareasApp extends StatelessWidget {
  const GestorTareasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestor de Tareas',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF38BDF8),
          brightness: Brightness.dark,
        ),
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int indiceActual = 0;

  final pantallas = const [
    InicioScreen(),
    TareasScreen(),
    ConfiguracionScreen(),
  ];

  void abrirFormulario() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FormularioTarea(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: indiceActual,
        children: pantallas,
      ),

      floatingActionButton: indiceActual != 2
          ? FloatingActionButton(
              onPressed: abrirFormulario,
              backgroundColor: const Color(0xFF38BDF8),
              foregroundColor: Colors.black,
              child: const Icon(Icons.add),
            )
          : null,

      bottomNavigationBar: BarraNavegacion(
        indice: indiceActual,
        onCambiar: (indice) {
          setState(() {
            indiceActual = indice;
          });
        },
      ),
    );
  }
}
