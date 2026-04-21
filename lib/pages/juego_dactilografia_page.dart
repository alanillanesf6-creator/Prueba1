import 'package:flutter/material.dart';
import 'dart:math';

class NivelDactilografiaPage extends StatelessWidget {
  const NivelDactilografiaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Atrapa las Letras',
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
                '¡A calentar esos dedos!',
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
                'Nivel Básico: 1 Letra',
                1,
                const Color(0xFFFFB7B2), // Rojo/Rosa pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Medio',
                'Nivel Medio: 3 Letras',
                3,
                const Color(0xFFE2F0CB), // Verde limón pastel
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                'Avanzado',
                'Nivel Avanzado: 5 Letras',
                5,
                const Color(0xFFB5EAD7), // Menta pastel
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
    int longitud,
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
                DactilografiaGamePage(longitudPalabra: longitud, nivel: title),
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
// 2. PANTALLA DEL JUEGO DE DACTILOGRAFÍA
// -----------------------------------------------------------------------------
class DactilografiaGamePage extends StatefulWidget {
  final int longitudPalabra;
  final String nivel;

  const DactilografiaGamePage({
    super.key,
    required this.longitudPalabra,
    required this.nivel,
  });

  @override
  State<DactilografiaGamePage> createState() => _DactilografiaGamePageState();
}

class _DactilografiaGamePageState extends State<DactilografiaGamePage> {
  final Random _random = Random();
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode(); // Para mantener el teclado abierto

  String _palabraObjetivo = '';
  String _mensaje = '';
  Color _colorMensaje = Colors.transparent;

  // Diccionarios de palabras amigables según nivel
  final List<String> _letras = [
    'A',
    'E',
    'I',
    'O',
    'U',
    'M',
    'P',
    'S',
    'L',
    'T',
  ];
  final List<String> _palabras3 = [
    'SOL',
    'PAN',
    'LUZ',
    'MAR',
    'OSO',
    'UVA',
    'PEZ',
    'SAL',
  ];
  final List<String> _palabras5 = [
    'ARBOL',
    'PERRO',
    'GATO',
    'NUBES',
    'LUNAS',
    'FELIZ',
    'LAPIZ',
    'RELOJ',
  ];

  @override
  void initState() {
    super.initState();
    _generarNuevaPalabra();

    // Abre el teclado automáticamente al entrar al juego
    Future.delayed(const Duration(milliseconds: 300), () {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _generarNuevaPalabra() {
    String nuevaPalabra = '';

    if (widget.longitudPalabra == 1) {
      nuevaPalabra = _letras[_random.nextInt(_letras.length)];
    } else if (widget.longitudPalabra == 3) {
      nuevaPalabra = _palabras3[_random.nextInt(_palabras3.length)];
    } else {
      nuevaPalabra = _palabras5[_random.nextInt(_palabras5.length)];
    }

    setState(() {
      _palabraObjetivo = nuevaPalabra;
      _textController.clear();
      _mensaje = '¡Escribe lo que ves!';
      _colorMensaje = const Color(0xFF2C3E50);
    });
  }

  void _verificarRespuesta(String textoIngresado) {
    // Solo verificamos si la longitud ingresada es igual o mayor a la objetivo
    if (textoIngresado.length >= widget.longitudPalabra) {
      if (textoIngresado.toUpperCase() == _palabraObjetivo) {
        setState(() {
          _mensaje = '¡Súper bien!';
          _colorMensaje = const Color(0xFF2E8B57); // Verde éxito
        });

        // Espera un ratito para que el niño vea el mensaje de éxito y luego cambia
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (mounted) _generarNuevaPalabra();
        });
      } else {
        setState(() {
          _mensaje = 'Casi... ¡Intenta de nuevo!';
          _colorMensaje = const Color(0xFFC0392B); // Rojo suave
        });
      }
    } else {
      // Borramos el mensaje de error si el niño está corrigiendo
      setState(() {
        _mensaje = '¡Sigue escribiendo!';
        _colorMensaje = const Color(0xFF2C3E50);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: Text(
          'Teclado - ${widget.nivel}',
          style: const TextStyle(
            color: Color(0xFF2C3E50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GestureDetector(
        // Si tocan fuera del teclado, aseguramos que puedan volver a abrirlo
        onTap: () => FocusScope.of(context).requestFocus(_focusNode),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Tarjeta con la Palabra a copiar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFE0E0E0), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  _palabraObjetivo,
                  style: const TextStyle(
                    fontSize: 56, // Letra muy grande y clara
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3498DB), // Azul amigable
                    letterSpacing:
                        8, // Separación amplia entre letras para dislexia
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),

              // 2. Mensaje de feedback
              Text(
                _mensaje,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _colorMensaje,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // 3. Campo de texto (Input)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _textController,
                  focusNode: _focusNode,
                  onChanged: _verificarRespuesta, // Revisa letra por letra
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                    letterSpacing: 8,
                  ),
                  textCapitalization: TextCapitalization
                      .characters, // Fuerza mayúsculas en el teclado
                  decoration: InputDecoration(
                    hintText: widget.longitudPalabra == 1
                        ? 'Escribe aquí...'
                        : 'Escribe la palabra...',
                    hintStyle: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[400],
                      letterSpacing: 0,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(
                        color: Color(0xFF3498DB),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(
                        color: Color(0xFF3498DB),
                        width: 3,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Pequeña ayuda visual
              const Text(
                'Toca el recuadro blanco para abrir el teclado',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
