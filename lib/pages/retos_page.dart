import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RetosPage extends StatefulWidget {
  const RetosPage({super.key});

  @override
  State<RetosPage> createState() => _RetosPageState();
}

class _RetosPageState extends State<RetosPage> {
  final User? user = FirebaseAuth.instance.currentUser;
  bool _isLoading = true;

  // Definimos las misiones y a qué variable de la base de datos están conectadas
  final List<Map<String, dynamic>> _misionesDefinidas = [
    {
      'id': 'mision_sumas',
      'titulo': 'Matemático Veloz',
      'descripcion': 'Juega 3 partidas de sumas',
      'meta': 3,
      'campo_bd': 'progreso_sumas', // Nombre del campo en Firestore
      'recompensa': 50,
      'icono': Icons.calculate_rounded,
      'color': const Color(0xFFFFA726),
    },
    {
      'id': 'mision_vocales',
      'titulo': 'Explorador de Letras',
      'descripcion': 'Encuentra 5 vocales',
      'meta': 5,
      'campo_bd': 'progreso_vocales',
      'recompensa': 30,
      'icono': Icons.abc_rounded,
      'color': const Color(0xFF42A5F5),
    },
    {
      'id': 'mision_historias',
      'titulo': 'Oído Atento',
      'descripcion': 'Escucha 2 historias',
      'meta': 2,
      'campo_bd': 'progreso_historias',
      'recompensa': 40,
      'icono': Icons.headphones_rounded,
      'color': const Color(0xFF66BB6A),
    },
  ];

  @override
  void initState() {
    super.initState();
    _inicializarPerfilUsuario();
  }

  // Crea el documento en la base de datos si el usuario es nuevo
  Future<void> _inicializarPerfilUsuario() async {
    if (user == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user!.uid);
    final docSnap = await docRef.get();

    if (!docSnap.exists) {
      // Valores por defecto al registrarse
      await docRef.set({
        'estrellas': 0,
        'progreso_sumas': 0,
        'progreso_vocales': 0,
        'progreso_historias': 0,
        'misiones_reclamadas': [], // Lista de IDs de misiones ya cobradas
        'medallas_desbloqueadas': [],
      });
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  // Función REAL para reclamar la recompensa y guardarla en Firebase
  Future<void> _reclamarRecompensa(
    String misionId,
    int cantidadEstrellas,
  ) async {
    if (user == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user!.uid);

    // Actualizamos la base de datos: sumamos estrellas y marcamos la misión como reclamada
    await docRef.update({
      'estrellas': FieldValue.increment(cantidadEstrellas),
      'misiones_reclamadas': FieldValue.arrayUnion([misionId]),
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 28),
              const SizedBox(width: 10),
              Text(
                '¡Genial! Ganaste $cantidadEstrellas estrellas 🌟',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF4CAF50),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      );
    }
  }

  // --- FUNCIÓN DE PRUEBA (Para que tú veas cómo funciona) ---
  // Al tocar la varita mágica, se simula que el niño jugó y aumenta el progreso
  Future<void> _simularJuego() async {
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user!.uid)
        .update({
          'progreso_sumas': FieldValue.increment(1),
          'progreso_vocales': FieldValue.increment(1),
          'progreso_historias': FieldValue.increment(1),
        });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Progreso simulado +1!'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || user == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFFEFCF1),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF0566B5)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: const Text(
          'Mis Retos y Logros',
          style: TextStyle(
            color: Color(0xFF2C3E50),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        actions: [
          // BOTÓN DE PRUEBA PARA SIMULAR PROGRESO
          IconButton(
            icon: const Icon(Icons.auto_fix_high, color: Colors.amber),
            tooltip: 'Simular progreso',
            onPressed: _simularJuego,
          ),
        ],
      ),
      // StreamBuilder escucha la base de datos en TIEMPO REAL
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('usuarios')
            .doc(user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: CircularProgressIndicator());
          }

          // Obtenemos todos los datos del usuario desde Firebase
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          final int misEstrellas = userData['estrellas'] ?? 0;
          final List reclamadas = userData['misiones_reclamadas'] ?? [];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // MARCADOR DE ESTRELLAS TOTALES
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.amber, width: 2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 30,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '$misEstrellas Estrellas',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8B5A00),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // SECCIÓN DE MISIONES
                const Row(
                  children: [
                    Icon(
                      Icons.assignment_turned_in_rounded,
                      color: Color(0xFF8B5A00),
                      size: 30,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Misiones de Hoy',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8B5A00),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Generamos las tarjetas leyendo el progreso desde la BD
                ..._misionesDefinidas.map((mision) {
                  final String id = mision['id'];
                  final int meta = mision['meta'];
                  final String campoBd = mision['campo_bd'];

                  // Leer progreso de la BD (evitando nulos)
                  int progresoActual = userData[campoBd] ?? 0;
                  if (progresoActual > meta)
                    progresoActual = meta; // No pasarse de la meta

                  final bool completada = progresoActual >= meta;
                  final bool yaReclamada = reclamadas.contains(id);

                  return _buildMisionCard(
                    id: id,
                    titulo: mision['titulo'],
                    descripcion: mision['descripcion'],
                    progresoActual: progresoActual,
                    meta: meta,
                    recompensa: mision['recompensa'],
                    icono: mision['icono'],
                    color: mision['color'],
                    completada: completada,
                    reclamada: yaReclamada,
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMisionCard({
    required String id,
    required String titulo,
    required String descripcion,
    required int progresoActual,
    required int meta,
    required int recompensa,
    required IconData icono,
    required Color color,
    required bool completada,
    required bool reclamada,
  }) {
    double porcentaje = progresoActual / meta;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: completada && !reclamada ? Colors.amber : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icono, color: color, size: 35),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                Text(
                  descripcion,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: porcentaje,
                          backgroundColor: Colors.grey.shade200,
                          color: color,
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '$progresoActual/$meta',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),

          // Lógica del Botón
          if (completada && !reclamada)
            ElevatedButton(
              onPressed: () => _reclamarRecompensa(id, recompensa),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 15,
                ),
                elevation: 0,
              ),
              child: const Text(
                '¡Reclamar!',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            )
          else if (reclamada)
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.green,
              size: 40,
            )
          else
            const Icon(Icons.lock_clock, color: Colors.grey, size: 30),
        ],
      ),
    );
  }
}
