
import 'package:flutter_test/flutter_test.dart';
import 'package:gestor_tareas/main.dart';

void main() {
  testWidgets('La aplicación inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const GestorTareasApp());

    expect(find.text('¡Hola!'), findsOneWidget);
    expect(find.text('Organiza tus actividades de hoy.'), findsOneWidget);
    expect(find.text('Pendientes'), findsOneWidget);
    expect(find.text('Completadas'), findsOneWidget);
  });
}
