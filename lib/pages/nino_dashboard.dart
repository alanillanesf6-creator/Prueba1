import 'package:flutter/material.dart';
import 'package:prueba1/pages/juegos_menu.dart';
import 'historias_menu_page.dart'; 
import 'retos_page.dart'; 

class NinoDashboard extends StatelessWidget {
  const NinoDashboard({super.key});

  // Colores consistentes con tu diseño
  final Color bgBackground = const Color(0xFFFEFCF1);
  final Color colorPrimary = const Color(0xFF0566B5);
  final Color colorSecondary = const Color(0xFF3E7100);
  final Color colorTertiary = const Color(0xFF8B5A00);
  final Color colorError = const Color(0xFFAF3D3B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgBackground,
      appBar: AppBar(
        backgroundColor: bgBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorPrimary, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "EduAventura",
          style: TextStyle(
            color: colorPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [_buildPointsBadge()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroSection(),
            const SizedBox(height: 40),

            // Grid de Navegación con navegación funcional
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: [
                _navCard(
                  context,
                  "Mis Juegos",
                  Icons.videogame_asset,
                  colorPrimary,
                  "12 Disponibles",
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const JuegosMenuPage(),
                    ),
                  ),
                ),

                // --- ¡AQUÍ ESTÁ EL CAMBIO! ---
                _navCard(
                  context,
                  "Historias",
                  Icons.auto_stories,
                  colorSecondary,
                  "3 Nuevas",
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      // Esto llama al menú de historias que creamos
                      builder: (context) => const HistoriasMenuPage(),
                    ),
                  ),
                ),

                // -----------------------------
                _navCard(
                  context,
                  "Retos",
                  Icons.emoji_events,
                  colorTertiary,
                  "Diario: 0/3",
                  () => print("Navegar a Retos"),
                ),
                _navCard(
                  context,
                  "Recompensas",
                  Icons.redeem,
                  colorError,
                  "¡Canjea!",
                  () => print("Navegar a Recompensas"),
                ),
              ],
            ),

            const SizedBox(height: 30),
            _buildProgressCard(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- WIDGETS DE APOYO ---

  Widget _buildPointsBadge() {
    return Container(
      margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFAEC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.stars, color: colorTertiary, size: 20),
          const SizedBox(width: 5),
          const Text(
            "1,240",
            style: TextStyle(
              color: Color(0xFF37392C),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "¡Hola, Aventurero!",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF37392C),
                ),
              ),
              Text(
                "¿Qué quieres aprender hoy?",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFFA1FA49),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.rocket_launch,
            size: 40,
            color: Color(0xFF254800),
          ),
        ),
      ],
    );
  }

  Widget _navCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String sub,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border(bottom: BorderSide(color: color, width: 6)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(sub, style: TextStyle(fontSize: 10, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F4E5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Tu Progreso Semanal",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: 0.65,
            backgroundColor: Colors.white,
            color: colorPrimary,
            minHeight: 10,
          ),
          const SizedBox(height: 10),
          const Text(
            "¡Estás al 65% de tu meta!",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: bgBackground,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomItem(Icons.home, "Home", true),
          _bottomItem(Icons.extension, "Games", false),
          _bottomItem(Icons.stars, "Progress", false),
          _bottomItem(Icons.settings, "Settings", false),
        ],
      ),
    );
  }

  Widget _bottomItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? colorPrimary : Colors.grey),
        Text(
          label,
          style: TextStyle(
            color: active ? colorPrimary : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
