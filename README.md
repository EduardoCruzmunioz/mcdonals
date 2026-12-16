# mcdonals

Aplicación Flutter de pedidos tipo kiosko táctil inspirada en McDonald's, desarrollada para la práctica de componentes (2DAM - Programación Móvil con Flutter, UD03).

## Widget principal implementado

**Controles de UI (`SwitchListTile`, `ExpansionTile` + `RadioListTile` y `CheckboxListTile`)** para personalizar el pedido desde `OrderOptionsScreen` (`lib/order_options_screen.dart`), accesible pulsando el resumen del pedido o el botón `Opciones` del panel lateral `My Order` en `lib/main.dart`:

- **`SwitchListTile`**: alterna el modo de entrega entre **Para llevar (Take Out)** y **Comer aquí**, actualizando su subtítulo de forma dinámica.
- **`ExpansionTile` + `RadioListTile<TamanoMenu>`**: menú desplegable para elegir un único tamaño basado en `enum TamanoMenu` (`Pequeño +$0.00`, `Mediano +$1.00`, `Grande +$2.00`), recalculando el total en tiempo real.
- **`CheckboxListTile`** (4 opciones): selección múltiple e independiente para extras y salsas (*Salsa Kétchup*, *Salsa Barbacoa*, *Sin hielo en la bebida* e *Incluir servilletas*).
- Al pulsar **`Guardar pedido`**, devuelve un objeto `PreferenciasPedido` a `MyHomePage`, actualizando en el panel `My Order` el modo de entrega, el tamaño del menú, el número de extras (`cantidadExtras`) y el importe total.

## Flujo de interacción

```mermaid
flowchart LR
    A["MyHomePage ('My Order')"] -->|"Pulsa 'Opciones' o resumen"| B["OrderOptionsScreen"]
    B --> C["SwitchListTile + ExpansionTile/RadioListTile + CheckboxListTile"]
    C -->|"Pulsa 'Guardar pedido'"| D["Retorna PreferenciasPedido y recalcula total"]
```

## Estructura del proyecto

- `lib/main.dart`: pantalla principal dividida entre el menú de productos y el panel lateral `My Order`.
- `lib/order_options_screen.dart`: pantalla de personalización del pedido con `TamanoMenu`, `PreferenciasPedido` y los controles de UI.
- `lib/menu_option.dart`: tarjeta de categoría del menú con soporte para descuento.
- `lib/popular_item.dart`: tarjeta de producto popular.
- `lib/order_item.dart`: fila de artículo en la lista del pedido.
- `test/order_options_test.dart`: 2 pruebas de widgets (interacción con `SwitchListTile`, `RadioListTile` y `CheckboxListTile`, y actualización del panel en `MyHomePage`).

## Dependencias

- `flutter`
- `google_fonts`
- `flutter_svg`

## Ejecución y pruebas

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```
