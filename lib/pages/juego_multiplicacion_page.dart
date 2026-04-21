import 'package:flutter/material.dart';
import 'dart:math';

class NivelMultiplicacionPage extends StatelessWidget {
  const NivelMultiplicacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Juego de Multiplicación',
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
                '¿Listo para multiplicar?',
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
                'Tablas del 1 al 5',
                5,
                const Color(0xFFC1E1C1), // Verde pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Medio',
                'Tablas del 1 al 10',
                10,
                const Color(0xFFFDFD96), // Amarillo pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Avanzado',
                'Tablas del 1 al 12',
                12,
                const Color(0xFFFFB347), // Naranja pastel suave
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
                MultiplicacionGamePage(rangoMaximo: maxRange, nivel: title),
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
// 2. PANTALLA DEL JUEGO DE MULTIPLICACIÓN
// -----------------------------------------------------------------------------
class MultiplicacionGamePage extends StatefulWidget {
  final int rangoMaximo;
  final String nivel;

  const MultiplicacionGamePage({
    super.key,
    required this.rangoMaximo,
    required this.nivel,
  });

  @override
  State<MultiplicacionGamePage> createState() => _MultiplicacionGamePageState();
}

class _MultiplicacionGamePageState extends State<MultiplicacionGamePage> {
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
    // Generar ambos números dentro del rango permitido (ej. 1 a 10)
    _numero1 = _random.nextInt(widget.rangoMaximo) + 1;
    _numero2 = _random.nextInt(widget.rangoMaximo) + 1;

    _respuestaCorrecta = _numero1 * _numero2;

    _opciones = [_respuestaCorrecta];

    // Generar 3 opciones falsas que parezcan creíbles
    while (_opciones.length < 4) {
      // Usamos un offset para sumar o restar un poco al resultado real
      int offset = _random.nextInt(10) - 4;
      if (offset == 0) offset = 2; // Evitamos que sea el mismo número

      int opcionFalsa = _respuestaCorrecta + offset;

      // Evitar opciones negativas y duplicados
      if (opcionFalsa >= 0 && !_opciones.contains(opcionFalsa)) {
        _opciones.add(opcionFalsa);
      }
    }

    // Mezclar las opciones para que la correcta no esté siempre en el mismo lugar
    _opciones.shuffle();

    setState(() {
      _mensaje = '¿Cuánto es?';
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
          'Multiplicación - ${widget.nivel}',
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
                '$_numero1 × $_numero2 = ?', // Usé el símbolo de multiplicación (×)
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
          backgroundColor: const Color(0xFFE8F5E9), // Verde muy clarito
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
