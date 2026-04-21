import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Necesario para saber QUIÉN compró
import '../services/cart_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartService _cartService = CartService();

  Future<void> _finalizarCompra() async {
    if (_cartService.items.isEmpty) return;

    // Verificar usuario
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes iniciar sesión para comprar'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    final FirebaseFirestore db = FirebaseFirestore.instance;
    final WriteBatch batch = db.batch();

    try {
      // 1. PREPARAR RESTA DE STOCK
      for (var item in _cartService.items) {
        DocumentReference ref = db.collection('productos').doc(item.id);
        batch.update(ref, {'stock': FieldValue.increment(-item.cantidad)});
      }

      // 2. EJECUTAR RESTA DE STOCK
      await batch.commit();

      // 3. --- NUEVO: GUARDAR EL HISTORIAL DEL PEDIDO ---
      await db.collection('pedidos').add({
        'usuarioId': user.uid,
        'usuarioEmail': user.email,
        'fecha': FieldValue.serverTimestamp(), // La hora exacta del servidor
        'total': _cartService.obtenerTotal(),
        'items': _cartService.items
            .map(
              (item) => {
                'nombre': item.nombre,
                'cantidad': item.cantidad,
                'precio': item.precio,
                'subtotal': item.precio * item.cantidad,
              },
            )
            .toList(),
      });

      // 4. LIMPIAR Y SALIR
      _cartService.limpiarCarrito();

      if (mounted) {
        Navigator.pop(context); // Cierra carga
        Navigator.pop(context); // Cierra carrito

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Pedido registrado correctamente!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Mi Carrito", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _cartService.items.isEmpty
          ? const Center(
              child: Text(
                "Tu carrito está vacío",
                style: TextStyle(color: Colors.white),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _cartService.items.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: Colors.white10),
                    itemBuilder: (context, index) {
                      final item = _cartService.items[index];
                      return ListTile(
                        title: Text(
                          item.nombre,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "${item.cantidad} x Bs ${item.precio}",
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => setState(
                            () => _cartService.eliminarProducto(item.id),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  color: const Color(0xFF1E1E1E),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "TOTAL:",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                          Text(
                            "Bs ${_cartService.obtenerTotal().toStringAsFixed(2)}",
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _finalizarCompra,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          child: const Text(
                            "CONFIRMAR PEDIDO",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
