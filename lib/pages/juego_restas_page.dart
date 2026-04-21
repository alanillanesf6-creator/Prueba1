import 'package:flutter/material.dart';
import 'dart:math';

// -----------------------------------------------------------------------------
// 1. PANTALLA DE SELECCIÓN DE NIVEL (RESTAS)
// -----------------------------------------------------------------------------
class NivelRestaPage extends StatelessWidget {
  const NivelRestaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Juego de Restas',
          style: TextStyle(
            color: Color(0xFF2C3E50),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '¿Listo para restar?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              _buildLevelButton(
                context,
                'Fácil',
                'Números del 1 al 10',
                10,
                const Color(0xFFFFD1DC), // Rosa pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Medio',
                'Números del 1 al 20',
                20,
                const Color(0xFFB39EB5), // Morado pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Avanzado',
                'Números del 1 al 50',
                50,
                const Color(0xFFFF6961), // Rojo pastel suave
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelButton(
    BuildContext context,
    String title,
    String subtitle,
    int maxRange,
    Color bgColor,
  ) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: const Color(0xFF1C2833),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        minimumSize: const Size(double.infinity, 90),
        elevation: 0,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RestaGamePage(rangoMaximo: maxRange, nivel: title),
          ),
        );
      },
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. PANTALLA DEL JUEGO DE RESTAS
// -----------------------------------------------------------------------------
class RestaGamePage extends StatefulWidget {
  final int rangoMaximo;
  final String nivel;

  const RestaGamePage({
    super.key,
    required this.rangoMaximo,
    required this.nivel,
  });

  @override
  State<RestaGamePage> createState() => _RestaGamePageState();
}

class _RestaGamePageState extends State<RestaGamePage> {
  final Random _random = Random();
  int _numero1 = 0;
  int _numero2 = 0;
  int _respuestaCorrecta = 0;
  List<int> _opciones = [];
  String _mensaje = '';
  Color _colorMensaje = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _generarNuevoProblema();
  }

  void _generarNuevoProblema() {
    // Generar el primer número dentro del rango
    _numero1 = _random.nextInt(widget.rangoMaximo) + 1;
    // Generar el segundo número asegurando que sea menor o igual al primero
    _numero2 = _random.nextInt(_numero1 + 1);

    _respuestaCorrecta = _numero1 - _numero2;

    _opciones = [_respuestaCorrecta];
    while (_opciones.length < 4) {
      int offset = _random.nextInt(6) - 3;
      int opcionFalsa = _respuestaCorrecta + offset;
      // Evitar opciones negativas y duplicados
      if (opcionFalsa >= 0 && !_opciones.contains(opcionFalsa)) {
        _opciones.add(opcionFalsa);
      } else if (!_opciones.contains(_respuestaCorrecta + 5)) {
        _opciones.add(_respuestaCorrecta + 5);
      }
    }
    _opciones.shuffle();

    setState(() {
      _mensaje = '¿Cuánto queda?';
      _colorMensaje = const Color(0xFF2C3E50);
    });
  }

  void _verificarRespuesta(int respuestaSeleccionada) {
    if (respuestaSeleccionada == _respuestaCorrecta) {
      setState(() {
        _mensaje = '¡Genial! Lo lograste';
        _colorMensaje = const Color(0xFF2E8B57);
      });
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) _generarNuevoProblema();
      });
    } else {
      setState(() {
        _mensaje = 'Casi... ¡Inténtalo otra vez!';
        _colorMensaje = const Color(0xFFC0392B);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: Text(
          'Restas - ${widget.nivel}',
          style: const TextStyle(
            color: Color(0xFF2C3E50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: const Color(0xFFE0E0E0), width: 2),
              ),
              child: Text(
                '$_numero1 - $_numero2 = ?',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                  letterSpacing: 4,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            Text(
              _mensaje,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: _colorMensaje,
              ),
              textAlign: TextAlign.center,
            ),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: _opciones.map((opcion) {
                return _buildOpcionButton(opcion);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpcionButton(int numero) {
    return SizedBox(
      width: 130,
      height: 90,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE1F5FE), // Azul muy clarito
          foregroundColor: const Color(0xFF1C2833),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        onPressed: () => _verificarRespuesta(numero),
        child: Text(
          numero.toString(),
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
