import 'package:flutter/material.dart';
import 'dart:math';

// -----------------------------------------------------------------------------
// 1. PANTALLA DE SELECCIÓN DE NIVEL
// -----------------------------------------------------------------------------
class NivelSumaPage extends StatelessWidget {
  const NivelSumaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo color crema suave para reducir la fatiga visual
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Juego de Sumas',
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
                '¿Qué nivel quieres jugar?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Botones con colores suaves pero diferenciados
              _buildLevelButton(
                context,
                'Fácil',
                'Suma de 2 números',
                2,
                const Color(0xFFAEC6CF),
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Medio',
                'Suma de 3 números',
                3,
                const Color(0xFFFFB347),
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Avanzado',
                'Suma de 5 números',
                5,
                const Color(0xFF77DD77),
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
    int numCount,
    Color bgColor,
  ) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: const Color(
          0xFF1C2833,
        ), // Texto oscuro para alto contraste
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        minimumSize: const Size(double.infinity, 90),
        elevation:
            0, // Sin sombras duras para mantener un diseño plano y limpio
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                SumaGamePage(numeroDeSumandos: numCount, nivel: title),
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
// 2. PANTALLA DEL JUEGO DE SUMAS
// -----------------------------------------------------------------------------
class SumaGamePage extends StatefulWidget {
  final int numeroDeSumandos;
  final String nivel;

  const SumaGamePage({
    super.key,
    required this.numeroDeSumandos,
    required this.nivel,
  });

  @override
  State<SumaGamePage> createState() => _SumaGamePageState();
}

class _SumaGamePageState extends State<SumaGamePage> {
  final Random _random = Random();
  List<int> _numeros = [];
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
    _numeros.clear();
    _respuestaCorrecta = 0;

    // Generamos números del 1 al 10 para mantener la accesibilidad cognitiva
    for (int i = 0; i < widget.numeroDeSumandos; i++) {
      int num = _random.nextInt(10) + 1;
      _numeros.add(num);
      _respuestaCorrecta += num;
    }

    // Generar opciones falsas lógicas
    _opciones = [_respuestaCorrecta];
    while (_opciones.length < 4) {
      int offset =
          _random.nextInt(10) - 4; // Variación cercana a la respuesta real
      int opcionFalsa = _respuestaCorrecta + offset;
      if (opcionFalsa > 0 && !_opciones.contains(opcionFalsa)) {
        _opciones.add(opcionFalsa);
      }
    }
    _opciones.shuffle();

    setState(() {
      _mensaje = '¡Tú puedes!';
      _colorMensaje = const Color(0xFF2C3E50);
    });
  }

  void _verificarRespuesta(int respuestaSeleccionada) {
    if (respuestaSeleccionada == _respuestaCorrecta) {
      setState(() {
        _mensaje = '¡Excelente!';
        _colorMensaje = const Color(
          0xFF2E8B57,
        ); // Verde oscuro (contraste seguro)
      });
      // Espera breve para que el niño vea su éxito antes de cambiar
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) _generarNuevoProblema();
      });
    } else {
      setState(() {
        _mensaje = 'Intenta de nuevo';
        _colorMensaje = const Color(
          0xFFC0392B,
        ); // Rojo oscuro (contraste seguro)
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
          'Nivel ${widget.nivel}',
          style: const TextStyle(
            color: Color(0xFF2C3E50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Contenedor de la Operación Matemática
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: const Color(0xFFE0E0E0), width: 2),
              ),
              child: Text(
                '${_numeros.join(' + ')} = ?',
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                  letterSpacing:
                      4, // Ayuda a niños con dislexia a separar los números
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Mensaje de Retroalimentación
            Text(
              _mensaje,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: _colorMensaje,
              ),
              textAlign: TextAlign.center,
            ),

            // Opciones de Respuesta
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
      width: 130, // Botones anchos para facilitar la motricidad
      height: 90,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD5E8D4), // Verde pastel muy suave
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
