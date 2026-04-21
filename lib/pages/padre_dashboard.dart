import 'package:flutter/material.dart';

class PadreDashboard extends StatelessWidget {
  const PadreDashboard({super.key});

  // Colores extraídos de tu configuración
  final Color bgBackground = const Color(0xFFFEFCF1);
  final Color colorPrimary = const Color(0xFF0566B5);
  final Color colorSecondary = const Color(0xFF3E7100); // Verde para el padre
  final Color colorSurfaceContainer = const Color(0xFFF5F4E5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgBackground,
      appBar: AppBar(
        backgroundColor: bgBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Panel de Control",
          style: TextStyle(color: colorPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Gestión de Aventureros",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Supervisa el avance y configura los límites de tiempo.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Tarjeta de Resumen Rápido
            _buildStatCard(
              "Tiempo hoy",
              "1h 15min",
              Icons.timer,
              colorSecondary,
            ),
            const SizedBox(height: 16),

            // Grid de Opciones
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _buildMenuOption("Progreso", Icons.bar_chart, colorPrimary),
                _buildMenuOption("Límites", Icons.lock_clock, Colors.orange),
                _buildMenuOption(
                  "Contenido",
                  Icons.library_books,
                  colorSecondary,
                ),
                _buildMenuOption(
                  "Suscripción",
                  Icons.workspace_premium,
                  Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 32),
            const Text(
              "Actividad Reciente",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Lista de actividad
            _buildActivityItem(
              "Juan completó 'Reto Matemático'",
              "Hace 10 min",
            ),
            _buildActivityItem("Se alcanzó el límite diario", "Hace 2 horas"),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String val, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 40),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
              Text(
                val,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuOption(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String text, String time) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE9E9D7),
        child: Icon(Icons.notifications_none, size: 20),
      ),
      title: Text(text, style: const TextStyle(fontSize: 14)),
      subtitle: Text(time, style: const TextStyle(fontSize: 12)),
    );
  }
}
