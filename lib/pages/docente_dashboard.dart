import 'package:flutter/material.dart';

class DocenteDashboard extends StatelessWidget {
  const DocenteDashboard({super.key});

  // Colores del tema docente
  final Color bgBackground = const Color(0xFFFEFCF1);
  final Color colorDocente = const Color(0xFFF8A826);
  final Color colorPrimary = const Color(0xFF0566B5);
  final Color colorNino = const Color(0xFF68ABFF);
  final Color colorPadre = const Color(0xFFA1FA49);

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
        title: const Text(
          "Monitor Docente (Tiempo Real)",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          const Center(
            child: Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Badge(label: Text("EN VIVO"), backgroundColor: Colors.red),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuickSummary(),
            const SizedBox(height: 30),

            const Text(
              "Progreso de Alumnos (Área Niño)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildRealTimeList(
              name: "Mateo Rojas",
              status: "Jugando: Sumas Espaciales",
              progress: 0.85,
              color: colorNino,
              icon: Icons.videogame_asset,
            ),
            _buildRealTimeList(
              name: "Lucía Fernández",
              status: "Completó: Lectura Nivel 1",
              progress: 1.0,
              color: colorNino,
              icon: Icons.check_circle,
            ),

            const SizedBox(height: 30),

            const Text(
              "Interacción de Familia (Área Padre)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildRealTimeList(
              name: "Familia Rojas",
              status: "Padre revisando reportes ahora",
              progress: 0.4,
              color: colorPadre,
              icon: Icons.visibility,
            ),
            _buildRealTimeList(
              name: "Familia Fernández",
              status: "Límite de tiempo modificado",
              progress: 0.2,
              color: colorPadre,
              icon: Icons.settings_suggest,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickSummary() {
    return Row(
      children: [
        _buildSmallStat("Alumnos\nActivos", "12", colorNino),
        const SizedBox(width: 12),
        _buildSmallStat("Padres\nConectados", "5", colorPadre),
        const SizedBox(width: 12),
        _buildSmallStat("Alertas\nHoy", "2", Colors.redAccent),
      ],
    );
  }

  Widget _buildSmallStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRealTimeList({
    required String name,
    required String status,
    required double progress,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.2),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      status,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Text(
                "${(progress * 100).toInt()}%",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            color: color,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}
