import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 1. MODELO DE DATOS PARA LOS RETOS
// -----------------------------------------------------------------------------
class RetoVocal {
  final String palabraMostrar; // Ej: "G_TO"
  final List<String> letrasCorrectas; // Las letras que faltan en orden
  final String palabraCompleta;

  RetoVocal({
    required this.palabraMostrar,
    required this.letrasCorrectas,
    required this.palabraCompleta,
  });
}

// -----------------------------------------------------------------------------
// 2. SELECCIÓN DE NIVEL
// -----------------------------------------------------------------------------
class NivelVocalMenuPage extends StatelessWidget {
  const NivelVocalMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        title: const Text(
          "Dificultad de Vocales",
          style: TextStyle(
            color: Color(0xFF37392C),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF37392C)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLevelButton(
                context,
                "Fácil",
                "1 vocal faltante",
                Colors.lightBlue[100]!,
                1,
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                "Medio",
                "2-3 vocales faltantes",
                Colors.orange[100]!,
                2,
              ),
              const SizedBox(height: 20),
              _buildLevelButton(
                context,
                "Avanzado",
                "Palabras largas",
                Colors.purple[100]!,
                3,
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
    String sub,
    Color color,
    int level,
  ) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: const Color(0xFF37392C),
        minimumSize: const Size(double.infinity, 80),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
      ),
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VocalGamePage(dificultad: level),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(sub, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 3. PANTALLA DEL JUEGO DINÁMICO
// -----------------------------------------------------------------------------
class VocalGamePage extends StatefulWidget {
  final int dificultad;
  const VocalGamePage({super.key, required this.dificultad});

  @override
  State<VocalGamePage> createState() => _VocalGamePageState();
}

class _VocalGamePageState extends State<VocalGamePage> {
  late List<RetoVocal> retos;
  int indexActual = 0;
  int letraAdivinandoIndex = 0;
  String mensaje = "¡Tú puedes!";
  late List<String> progresoPalabra;

  @override
  void initState() {
    super.initState();
    _cargarRetos();
    _prepararRetoActual();
  }

  void _cargarRetos() {
    if (widget.dificultad == 1) {
      retos = [
        RetoVocal(
          palabraMostrar: "G_TO",
          letrasCorrectas: ["A"],
          palabraCompleta: "GATO",
        ),
        RetoVocal(
          palabraMostrar: "P_RRO",
          letrasCorrectas: ["E"],
          palabraCompleta: "PERRO",
        ),
        RetoVocal(
          palabraMostrar: "L_BO",
          letrasCorrectas: ["O"],
          palabraCompleta: "LOBO",
        ),
      ];
    } else if (widget.dificultad == 2) {
      retos = [
        RetoVocal(
          palabraMostrar: "P_L_T_",
          letrasCorrectas: ["E", "O", "A"],
          palabraCompleta: "PELOTA",
        ),
        RetoVocal(
          palabraMostrar: "C_M_N_",
          letrasCorrectas: ["A", "I", "O"],
          palabraCompleta: "CAMINO",
        ),
      ];
    } else {
      retos = [
        RetoVocal(
          palabraMostrar: "_STR_LL_",
          letrasCorrectas: ["E", "E", "A"],
          palabraCompleta: "ESTRELLA",
        ),
        RetoVocal(
          palabraMostrar: "B_C_CL_T_",
          letrasCorrectas: ["I", "I", "E", "A"],
          palabraCompleta: "BICICLETA",
        ),
      ];
    }
  }

  void _prepararRetoActual() {
    letraAdivinandoIndex = 0;
    progresoPalabra = retos[indexActual].palabraMostrar.split('');
  }

  void verificarVocal(String vocal) {
    String correcta = retos[indexActual].letrasCorrectas[letraAdivinandoIndex];

    if (vocal == correcta) {
      setState(() {
        int emptyIndex = progresoPalabra.indexOf('_');
        if (emptyIndex != -1) progresoPalabra[emptyIndex] = vocal;

        letraAdivinandoIndex++;

        if (letraAdivinandoIndex >= retos[indexActual].letrasCorrectas.length) {
          mensaje = "¡EXCELENTE! 🎉";
          Future.delayed(const Duration(seconds: 2), _siguienteReto);
        } else {
          mensaje = "¡Bien! Falta otra...";
        }
      });
    } else {
      setState(() {
        mensaje = "¡Inténtalo de nuevo! 🧐";
      });
    }
  }

  void _siguienteReto() {
    if (!mounted) return;
    setState(() {
      if (indexActual < retos.length - 1) {
        indexActual++;
        _prepararRetoActual();
        mensaje = "¡Siguiente palabra!";
      } else {
        mensaje = "¡ERES UN CAMPEÓN! 🏆";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0566B5)),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                mensaje,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0566B5),
                ),
              ),
              const SizedBox(height: 60),

              // PALABRA EN PANTALLA
              Text(
                progresoPalabra.join(''),
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 8,
                  color: Color(0xFF37392C),
                ),
              ),

              const SizedBox(height: 80),

              // TECLADO DE VOCALES
              Wrap(
                spacing: 15,
                runSpacing: 15,
                alignment: WrapAlignment.center,
                children: ["A", "E", "I", "O", "U"].map((v) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA1FA49),
                      foregroundColor: const Color(0xFF254800),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => verificarVocal(v),
                    child: Text(
                      v,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
