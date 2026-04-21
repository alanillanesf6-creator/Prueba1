import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// 1. IMPORTA EL NUEVO ARCHIVO (Asegúrate que el nombre coincida con tu archivo)
import 'vocal_game_page.dart';
import 'juego_sumas_page.dart';
import 'juego_restas_page.dart';
import 'busqueda_game_page.dart';
// ¡NUEVA IMPORTACIÓN! Ajusta la ruta si es necesario
import 'juego_multiplicacion_page.dart';
import 'juego_division_page.dart';
import 'juego_dactilografia_page.dart';

class JuegosMenuPage extends StatelessWidget {
  const JuegosMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFEFCF1),
        appBar: AppBar(
          title: const Text(
            "🎮 Selecciona tu Aventura",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Color(0xFF2C3E50),
            ),
          ),
          leading: Container(
            margin: const EdgeInsets.only(left: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF2C3E50),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFEFCF1), Color(0xFFFFF9E8)],
            ),
          ),
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 20),

              // JUEGO 1: VOCALES
              _buildGameCard(
                context,
                title: "Completa la Vocal",
                subtitle: "¡Aprende las vocales divirtiéndote!",
                description: "5 niveles interactivos con sonidos",
                icon: Icons.abc,
                iconColor: Colors.blue,
                backgroundColor: Colors.blue.shade50,
                buttonColor: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NivelVocalMenuPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // JUEGO 2: SUMAS
              _buildGameCard(
                context,
                title: "Aventura de Sumas",
                subtitle: "¡Suma números y sé un genio!",
                description: "Dificultad progresiva por cantidad",
                icon: Icons.add_circle_outline,
                iconColor: Colors.orange,
                backgroundColor: Colors.orange.shade50,
                buttonColor: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NivelSumaPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // JUEGO 3: RESTAS
              _buildGameCard(
                context,
                title: "Reto de Restas",
                subtitle: "¡Aprende a quitar y contar!",
                description: "Dificultad progresiva por magnitud",
                icon: Icons.remove_circle_outline,
                iconColor: Colors.redAccent,
                backgroundColor: Colors.red.shade50,
                buttonColor: Colors.redAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NivelRestaPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              // JUEGO 7: DACTILOGRAFÍA (TECLADO)
              _buildGameCard(
                context,
                title: "Atrapa las Letras",
                subtitle: "¡Aprende a usar el teclado!",
                description: "Escribe desde 1 hasta 5 letras",
                icon: Icons.keyboard_alt_rounded, // Ícono de teclado
                iconColor: Colors.indigo,
                backgroundColor: Colors.indigo.shade50,
                buttonColor: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NivelDactilografiaPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // --- NUEVO JUEGO: MULTIPLICACIÓN ---
              _buildGameCard(
                context,
                title: "Misión Multiplicar",
                subtitle: "¡Aprende las tablas jugando!",
                description: "Dificultad progresiva por tablas",
                icon: Icons.close, // Usando un icono de "X" de Material Icons
                iconColor: Colors.green,
                backgroundColor: Colors.green.shade50,
                buttonColor: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // Asegúrate de que el nombre de la clase coincide con el que creamos antes
                      builder: (context) => const NivelMultiplicacionPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              // JUEGO 6: DIVISIÓN
              _buildGameCard(
                context,
                title: "Desafío de División",
                subtitle: "¡Aprende a repartir y compartir!",
                description: "Dificultad progresiva por divisores",
                icon: Icons.safety_divider, // Un icono genial para división
                iconColor: Colors.cyan,
                backgroundColor: Colors.cyan.shade50,
                buttonColor: Colors.cyan,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // Asegúrate de importar el archivo arriba
                      builder: (context) => const NivelDivisionPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // JUEGO 5: BÚSQUEDA
              _buildGameCard(
                context,
                title: "¿Dónde está la bolita?",
                subtitle: "¡Entrena tu atención visual!",
                description: "3 niveles con velocidad progresiva",
                icon: Icons.ads_click,
                iconColor: Colors.purple,
                backgroundColor: Colors.purple.shade50,
                buttonColor: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NivelBusquedaMenuPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Tarjeta de información actualizada
              _buildInfoCard(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ... (Mantenemos los mismos métodos _buildWelcomeCard y _buildGameCard tal cual los tenías)

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF3498DB).withOpacity(0.1),
            const Color(0xFF2C3E50).withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF3498DB).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF3498DB).withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: Color(0xFF3498DB),
              size: 28,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "¡Aprende Jugando!",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Elige un juego y comienza tu aventura educativa",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required Color buttonColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(icon, size: 45, color: iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.star, size: 12, color: buttonColor),
                          const SizedBox(width: 4),
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 11,
                              color: buttonColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Actualizado para mostrar 5 juegos
  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2C3E50), Color(0xFF3498DB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events, color: Colors.amber, size: 22),
              SizedBox(width: 8),
              Text(
                "¡Estás Progresando!",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // ¡Cambiado a 5 juegos!
              _buildInfoItem(Icons.gamepad, "5 Juegos", Colors.white70),
              _buildInfoItem(Icons.auto_graph, "20+ Niveles", Colors.white70),
              _buildInfoItem(Icons.star_rate, "Puntajes", Colors.white70),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
