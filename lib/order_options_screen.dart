import 'package:flutter/material.dart';

enum TamanoMenu { pequeno, mediano, grande }

String nombreTamano(TamanoMenu tamano) {
  switch (tamano) {
    case TamanoMenu.pequeno:
      return 'Pequeño';
    case TamanoMenu.mediano:
      return 'Mediano';
    case TamanoMenu.grande:
      return 'Grande';
  }
}

double precioExtraTamano(TamanoMenu tamano) {
  switch (tamano) {
    case TamanoMenu.pequeno:
      return 0.0;
    case TamanoMenu.mediano:
      return 1.0;
    case TamanoMenu.grande:
      return 2.0;
  }
}

String textoPrecioTamano(TamanoMenu tamano) {
  switch (tamano) {
    case TamanoMenu.pequeno:
      return '+\$0.00';
    case TamanoMenu.mediano:
      return '+\$1.00';
    case TamanoMenu.grande:
      return '+\$2.00';
  }
}

class PreferenciasPedido {
  final bool esParaLlevar;
  final TamanoMenu tamanoMenu;
  final bool quiereKetchup;
  final bool quiereBarbacoa;
  final bool sinHielo;
  final bool quiereServilletas;

  const PreferenciasPedido({
    this.esParaLlevar = true,
    this.tamanoMenu = TamanoMenu.mediano,
    this.quiereKetchup = false,
    this.quiereBarbacoa = false,
    this.sinHielo = false,
    this.quiereServilletas = true,
  });

  int get cantidadExtras =>
      (quiereKetchup ? 1 : 0) +
      (quiereBarbacoa ? 1 : 0) +
      (sinHielo ? 1 : 0) +
      (quiereServilletas ? 1 : 0);
}

class OrderOptionsScreen extends StatefulWidget {
  final PreferenciasPedido preferenciasIniciales;
  final double totalBase;

  const OrderOptionsScreen({
    super.key,
    required this.preferenciasIniciales,
    required this.totalBase,
  });

  @override
  State<OrderOptionsScreen> createState() => _OrderOptionsScreenState();
}

class _OrderOptionsScreenState extends State<OrderOptionsScreen> {
  static const Color _amarilloMc = Color(0xFFFFCB3F);

  late bool _esParaLlevar;
  late TamanoMenu _tamanoSeleccionado;
  late bool _quiereKetchup;
  late bool _quiereBarbacoa;
  late bool _sinHielo;
  late bool _quiereServilletas;

  @override
  void initState() {
    super.initState();
    _esParaLlevar = widget.preferenciasIniciales.esParaLlevar;
    _tamanoSeleccionado = widget.preferenciasIniciales.tamanoMenu;
    _quiereKetchup = widget.preferenciasIniciales.quiereKetchup;
    _quiereBarbacoa = widget.preferenciasIniciales.quiereBarbacoa;
    _sinHielo = widget.preferenciasIniciales.sinHielo;
    _quiereServilletas = widget.preferenciasIniciales.quiereServilletas;
  }

  void _guardarYCerrar() {
    Navigator.pop(
      context,
      PreferenciasPedido(
        esParaLlevar: _esParaLlevar,
        tamanoMenu: _tamanoSeleccionado,
        quiereKetchup: _quiereKetchup,
        quiereBarbacoa: _quiereBarbacoa,
        sinHielo: _sinHielo,
        quiereServilletas: _quiereServilletas,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = (widget.totalBase + precioExtraTamano(_tamanoSeleccionado))
        .toStringAsFixed(2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.keyboard_arrow_left,
                        color: Colors.black,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Personalizar pedido',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Material(
                      color: Colors.grey[50],
                      child: SwitchListTile(
                        title: const Text('Para llevar (Take Out)'),
                        subtitle: Text(
                          _esParaLlevar
                              ? 'Empaquetado en bolsa para llevar'
                              : 'Servido en bandeja para comer aquí',
                        ),
                        value: _esParaLlevar,
                        onChanged: (valor) {
                          setState(() {
                            _esParaLlevar = !_esParaLlevar;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Material(
                      color: Colors.grey[50],
                      child: ExpansionTile(
                        title: const Text('Tamaño del menú'),
                        subtitle: Text(
                          '${nombreTamano(_tamanoSeleccionado)} (${textoPrecioTamano(_tamanoSeleccionado)})',
                        ),
                        children: [
                          RadioListTile<TamanoMenu>(
                            title: Text(nombreTamano(TamanoMenu.pequeno)),
                            subtitle: Text(
                              textoPrecioTamano(TamanoMenu.pequeno),
                            ),
                            value: TamanoMenu.pequeno,
                            groupValue: _tamanoSeleccionado,
                            onChanged: (valor) {
                              setState(() {
                                _tamanoSeleccionado = TamanoMenu.pequeno;
                              });
                            },
                          ),
                          RadioListTile<TamanoMenu>(
                            title: Text(nombreTamano(TamanoMenu.mediano)),
                            subtitle: Text(
                              textoPrecioTamano(TamanoMenu.mediano),
                            ),
                            value: TamanoMenu.mediano,
                            groupValue: _tamanoSeleccionado,
                            onChanged: (valor) {
                              setState(() {
                                _tamanoSeleccionado = TamanoMenu.mediano;
                              });
                            },
                          ),
                          RadioListTile<TamanoMenu>(
                            title: Text(nombreTamano(TamanoMenu.grande)),
                            subtitle: Text(
                              textoPrecioTamano(TamanoMenu.grande),
                            ),
                            value: TamanoMenu.grande,
                            groupValue: _tamanoSeleccionado,
                            onChanged: (valor) {
                              setState(() {
                                _tamanoSeleccionado = TamanoMenu.grande;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Material(
                      color: Colors.grey[50],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
                            child: Text(
                              'Extras y salsas',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          CheckboxListTile(
                            value: _quiereKetchup,
                            title: const Text('Salsa Kétchup'),
                            onChanged: (valor) {
                              setState(() {
                                _quiereKetchup = !_quiereKetchup;
                              });
                            },
                          ),
                          CheckboxListTile(
                            value: _quiereBarbacoa,
                            title: const Text('Salsa Barbacoa'),
                            onChanged: (valor) {
                              setState(() {
                                _quiereBarbacoa = !_quiereBarbacoa;
                              });
                            },
                          ),
                          CheckboxListTile(
                            value: _sinHielo,
                            title: const Text('Sin hielo en la bebida'),
                            onChanged: (valor) {
                              setState(() {
                                _sinHielo = !_sinHielo;
                              });
                            },
                          ),
                          CheckboxListTile(
                            value: _quiereServilletas,
                            title: const Text('Incluir servilletas'),
                            onChanged: (valor) {
                              setState(() {
                                _quiereServilletas = !_quiereServilletas;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    '\$$total',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: _guardarYCerrar,
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  decoration: BoxDecoration(
                    color: _amarilloMc,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                    child: Text(
                      'Guardar pedido',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
