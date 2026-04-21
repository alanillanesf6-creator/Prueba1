import 'package:flutter/material.dart';
import 'dart:math';

// -----------------------------------------------------------------------------
// 1. PANTALLA DE SELECCIÓN DE NIVEL (DIVISIÓN)
// -----------------------------------------------------------------------------
class NivelDivisionPage extends StatelessWidget {
  const NivelDivisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Juego de División',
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
                '¿Listo para dividir?',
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
                'Entre números del 1 al 5',
                5,
                const Color(0xFFB2EBF2), // Cyan pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Medio',
                'Entre números del 1 al 10',
                10,
                const Color(0xFF80DEEA), // Cyan un poco más fuerte
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Avanzado',
                'Entre números del 1 al 12',
                12,
                const Color(0xFF4DD0E1), // Cyan más vibrante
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
                DivisionGamePage(rangoMaximo: maxRange, nivel: title),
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
// 2. PANTALLA DEL JUEGO DE DIVISIÓN
// -----------------------------------------------------------------------------
class DivisionGamePage extends StatefulWidget {
  final int rangoMaximo;
  final String nivel;

  const DivisionGamePage({
    super.key,
    required this.rangoMaximo,
    required this.nivel,
  });

  @override
  State<DivisionGamePage> createState() => _DivisionGamePageState();
}

class _DivisionGamePageState extends State<DivisionGamePage> {
  final Random _random = Random();
  int _dividendo = 0;
  int _divisor = 0;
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
    // 1. Generamos el divisor (el número entre el que vamos a dividir)
    _divisor = _random.nextInt(widget.rangoMaximo) + 1;

    // 2. Generamos la respuesta correcta (el cociente) entre 1 y 10
    _respuestaCorrecta = _random.nextInt(10) + 1;

    // 3. Calculamos el dividendo para que la división sea siempre exacta
    _dividendo = _divisor * _respuestaCorrecta;

    _opciones = [_respuestaCorrecta];

    // Generar 3 opciones falsas
    while (_opciones.length < 4) {
      int offset = _random.nextInt(6) - 3;
      if (offset == 0) offset = 2;

      int opcionFalsa = _respuestaCorrecta + offset;

      if (opcionFalsa >= 0 && !_opciones.contains(opcionFalsa)) {
        _opciones.add(opcionFalsa);
      }
    }

    _opciones.shuffle();

    setState(() {
      _mensaje = '¿A cómo toca?';
      _colorMensaje = const Color(0xFF2C3E50);
    });
  }

  void _verificarRespuesta(int respuestaSeleccionada) {
    if (respuestaSeleccionada == _respuestaCorrecta) {
      setState(() {
        _mensaje = '¡Excelente!';
        _colorMensaje = const Color(0xFF2E8B57);
      });
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) _generarNuevoProblema();
      });
    } else {
      setState(() {
        _mensaje = 'Casi... ¡Sigue intentando!';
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
          'División - ${widget.nivel}',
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
                '$_dividendo ÷ $_divisor = ?', // Símbolo de división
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
          backgroundColor: const Color(0xFFE0F7FA), // Cyan muy clarito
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
