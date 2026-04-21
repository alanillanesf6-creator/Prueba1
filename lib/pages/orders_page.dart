import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Mis Pedidos", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // TRUCO: Quitamos el 'orderBy' de aquí para que Firebase no pida Índice.
        // Solo pedimos "dame los pedidos de este usuario".
        stream: FirebaseFirestore.instance
            .collection('pedidos')
            .where('usuarioId', isEqualTo: user?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          // 1. Cargando
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.orange),
            );
          }

          // 2. Errores simples
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error al cargar pedidos",
                style: TextStyle(color: Colors.red),
              ),
            );
          }

          // 3. Lista vacía
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.grey[800],
                    size: 80,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Aún no tienes pedidos",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // 4. ORDENAMIENTO MANUAL (Aquí ocurre la magia)
          // Convertimos a una lista que podamos manipular
          List<QueryDocumentSnapshot> pedidos = List.from(snapshot.data!.docs);

          // Los ordenamos en tu celular (del más nuevo al más viejo)
          pedidos.sort((a, b) {
            var dataA = a.data() as Map<String, dynamic>;
            var dataB = b.data() as Map<String, dynamic>;
            Timestamp tA = dataA['fecha'] ?? Timestamp.now();
            Timestamp tB = dataB['fecha'] ?? Timestamp.now();
            return tB.compareTo(tA); // Orden descendente
          });

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: pedidos.length,
            itemBuilder: (context, index) {
              final data = pedidos[index].data() as Map<String, dynamic>;

              // Formateo de Fecha
              String fechaStr = "Procesando...";
              if (data['fecha'] != null) {
                Timestamp t = data['fecha'];
                DateTime date = t.toDate();
                // Formato simple: DD/MM/AAAA Hora:Min
                fechaStr =
                    "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
              }

              final double total = (data['total'] ?? 0).toDouble();
              final List<dynamic> items = data['items'] ?? [];

              return Card(
                color: const Color(0xFF1E1E1E),
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.white10),
                ),
                child: ExpansionTile(
                  iconColor: const Color(0xFFF27F0D), // Naranja
                  collapsedIconColor: Colors.grey,
                  title: Text(
                    "Pedido: $fechaStr",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "Total: Bs ${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  children: items.map((prod) {
                    return ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      leading: const Icon(
                        Icons.receipt_long,
                        color: Colors.orange,
                        size: 18,
                      ),
                      title: Text(
                        "${prod['nombre']}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: Text(
                        "${prod['cantidad']} x Bs ${prod['precio']}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
