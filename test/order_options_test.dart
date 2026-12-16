import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mcdonals/main.dart';
import 'package:mcdonals/order_options_screen.dart';

void main() {
  testWidgets(
    'OrderOptionsScreen updates Switch, Radio, Checkboxes and returns PreferenciasPedido',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      PreferenciasPedido? preferenciasDevueltas;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    preferenciasDevueltas =
                        await Navigator.push<PreferenciasPedido>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const OrderOptionsScreen(
                              preferenciasIniciales: PreferenciasPedido(),
                              totalBase: 11.95,
                            ),
                          ),
                        );
                  },
                  child: const Text('Abrir'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();

      expect(find.text('Empaquetado en bolsa para llevar'), findsOneWidget);
      expect(find.text('\$12.95'), findsOneWidget);

      await tester.tap(find.text('Para llevar (Take Out)'));
      await tester.pumpAndSettle();
      expect(find.text('Servido en bandeja para comer aquí'), findsOneWidget);

      await tester.tap(find.text('Tamaño del menú'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Grande'));
      await tester.pumpAndSettle();
      expect(find.text('\$13.95'), findsOneWidget);

      final ketchup = find.text('Salsa Kétchup');
      await tester.ensureVisible(ketchup);
      await tester.tap(ketchup);

      final barbacoa = find.text('Salsa Barbacoa');
      await tester.ensureVisible(barbacoa);
      await tester.tap(barbacoa);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Guardar pedido'));
      await tester.pumpAndSettle();

      expect(preferenciasDevueltas, isNotNull);
      expect(preferenciasDevueltas!.esParaLlevar, isFalse);
      expect(preferenciasDevueltas!.tamanoMenu, TamanoMenu.grande);
      expect(preferenciasDevueltas!.quiereKetchup, isTrue);
      expect(preferenciasDevueltas!.quiereBarbacoa, isTrue);
      expect(preferenciasDevueltas!.cantidadExtras, 3);
    },
  );

  testWidgets(
    'MyHomePage opens OrderOptionsScreen from Opciones and reflects changes',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const MaterialApp(home: MyHomePage()));
      await tester.pumpAndSettle();

      expect(find.text('Para llevar'), findsOneWidget);
      expect(find.text('\$12.95'), findsOneWidget);

      await tester.tap(find.text('Opciones'));
      await tester.pumpAndSettle();

      expect(find.byType(OrderOptionsScreen), findsOneWidget);

      await tester.tap(find.text('Para llevar (Take Out)'));
      await tester.tap(find.text('Tamaño del menú'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Grande'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Guardar pedido'));
      await tester.pumpAndSettle();

      expect(find.text('Comer aquí'), findsOneWidget);
      expect(find.textContaining('Menú Grande'), findsOneWidget);
      expect(find.text('\$13.95'), findsOneWidget);
    },
  );
}
