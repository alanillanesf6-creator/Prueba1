import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/cart_service.dart';

class ProductListPage extends StatelessWidget {
  final String category;

  const ProductListPage({super.key, required this.category});

  void _agregarAlCarrito(
    BuildContext context,
    String docId,
    String nombre,
    double precio,
  ) {
    CartService().agregarProducto(docId, nombre, precio);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text('$nombre agregado al carrito')),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(milliseconds: 800),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Colores
    final Color primaryOrange = const Color(0xFFF27F0D);
    final Color bgDark = const Color(0xFF000000);
    final Color cardColor = const Color(0xFF1E1E1E);

    return Scaffold(
      backgroundColor: bgDark,
      appBar: AppBar(
        title: const Text("Productos", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('productos')
            .where('idCategoria', isEqualTo: category)
            .where('activo', isEqualTo: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFF27F0D)),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.remove_shopping_cart,
                    color: Colors.grey[800],
                    size: 60,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "No hay productos disponibles",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          final productos = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final doc = productos[index];
              final data = doc.data() as Map<String, dynamic>;

              final String docId = doc.id;
              final String nombre = data['nombre'] ?? 'Sin Nombre';
              final double precio = (data['precio'] ?? 0).toDouble();
              final int stock = (data['stock'] ?? 0).toInt();
              final String imagenUrl = (data['imagenUrl'] ?? '')
                  .toString()
                  .trim();
              final bool hayStock = stock > 0;

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  children: [
                    // === IMAGEN MEJORADA ===
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 90,
                        height: 90,
                        color: Colors.grey[900], // Fondo base
                        child: imagenUrl.isNotEmpty
                            ? Image.network(
                                imagenUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  // SI LA URL ESTÁ ROTA (Como en "agua")
                                  return Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.image_not_supported,
                                          color: Colors.grey[700],
                                          size: 30,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          "Sin foto",
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: primaryOrange,
                                          strokeWidth: 2,
                                        ),
                                      );
                                    },
                              )
                            // SI NO TIENE URL (Vacío)
                            : Center(
                                child: Icon(
                                  Icons.fastfood,
                                  color: Colors.grey[800],
                                  size: 40,
                                ),
                              ),
                      ),
                    ),

                    // =========================
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nombre,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          // Control de Stock visual
                          Text(
                            hayStock ? "Stock: $stock unid." : "¡AGOTADO!",
                            style: TextStyle(
                              color: hayStock
                                  ? Colors.grey[500]
                                  : Colors.redAccent,
                              fontSize: 12,
                              fontWeight: hayStock
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Bs $precio",
                                style: TextStyle(
                                  color: primaryOrange,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),

                              ElevatedButton(
                                onPressed: hayStock
                                    ? () => _agregarAlCarrito(
                                        context,
                                        docId,
                                        nombre,
                                        precio,
                                      )
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryOrange,
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor: Colors.grey[800],
                                  disabledForegroundColor: Colors.grey[600],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                ),
                                child: Text(hayStock ? "AGREGAR" : "SIN STOCK"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
