import 'package:flutter/material.dart';
import 'dart:math';

class NivelBusquedaMenuPage extends StatelessWidget {
  const NivelBusquedaMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        title: const Text(
          "¿Dónde está la bolita?",
          style: TextStyle(
            color: Color(0xFF37392C),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLevelButton(
              context,
              "Fácil",
              "3 Cajas",
              Colors.green[100]!,
              3,
            ),
            const SizedBox(height: 20),
            _buildLevelButton(
              context,
              "Medio",
              "6 Cajas",
              Colors.orange[100]!,
              6,
            ),
            const SizedBox(height: 20),
            _buildLevelButton(
              context,
              "Avanzado",
              "12 Cajas",
              Colors.red[100]!,
              12,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelButton(
    BuildContext context,
    String title,
    String sub,
    Color color,
    int cajas,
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
          builder: (context) => BusquedaGamePage(numCajas: cajas),
        ),
      ),
      child: Column(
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
// 2. PANTALLA DEL JUEGO
// -----------------------------------------------------------------------------
class BusquedaGamePage extends StatefulWidget {
  final int numCajas;
  const BusquedaGamePage({super.key, required this.numCajas});

  @override
  State<BusquedaGamePage> createState() => _BusquedaGamePageState();
}

class _BusquedaGamePageState extends State<BusquedaGamePage> {
  late int posicionCorrecta;
  int? cajaSeleccionada;
  bool juegoTerminado = false;
  String mensaje = "¡Encuentra la bolita mágica! 🧐";

  @override
  void initState() {
    super.initState();
    _reiniciarJuego();
  }

  void _reiniciarJuego() {
    setState(() {
      posicionCorrecta = Random().nextInt(widget.numCajas);
      cajaSeleccionada = null;
      juegoTerminado = false;
      mensaje = "¡Encuentra la bolita mágica! 🧐";
    });
  }

  void _verificarCaja(int index) {
    if (juegoTerminado) return;

    setState(() {
      cajaSeleccionada = index;
      if (index == posicionCorrecta) {
        mensaje = "¡LO LOGRASTE! 🏆";
        juegoTerminado = true;
      } else {
        mensaje = "¡Aquí no está! Intenta otra... ❌";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Column(
        children: [
          Text(
            mensaje,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0566B5),
            ),
          ),
          const SizedBox(height: 30),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: widget.numCajas > 6
                    ? 3
                    : 2, // Ajusta columnas según nivel
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
              ),
              itemCount: widget.numCajas,
              itemBuilder: (context, index) {
                bool estaAbierta =
                    cajaSeleccionada == index ||
                    (juegoTerminado && index == posicionCorrecta);
                bool esCorrecta = index == posicionCorrecta;

                return GestureDetector(
                  onTap: () => _verificarCaja(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: estaAbierta
                          ? Colors.white
                          : const Color(0xFFD4E157),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        if (!estaAbierta)
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                            offset: const Offset(0, 4),
                          ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        estaAbierta
                            ? (esCorrecta ? Icons.stars : Icons.close)
                            : Icons.inventory_2, // Icono de caja cerrada
                        size: 50,
                        color: estaAbierta
                            ? (esCorrecta ? Colors.orange : Colors.red)
                            : const Color(0xFF558B2F),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (juegoTerminado)
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA1FA49),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                ),
                onPressed: _reiniciarJuego,
                icon: const Icon(Icons.refresh, color: Color(0xFF254800)),
                label: const Text(
                  "Jugar de nuevo",
                  style: TextStyle(
                    color: Color(0xFF254800),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
