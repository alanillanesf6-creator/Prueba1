import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../pages/orders_page.dart'; // <--- IMPORTANTE

class AppDrawer extends StatelessWidget {
  final String usuarioNombre;
  final String usuarioEmail;

  const AppDrawer({
    super.key,
    required this.usuarioNombre,
    required this.usuarioEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1A1A1A),
      child: Column(
        children: [
          // CABECERA
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF27F0D), Colors.deepOrange],
              ),
            ),
            accountName: Text(
              usuarioNombre,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(usuarioEmail),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                usuarioNombre.isNotEmpty ? usuarioNombre[0].toUpperCase() : "U",
                style: const TextStyle(fontSize: 30, color: Color(0xFFF27F0D)),
              ),
            ),
          ),

          // OPCIONES DEL MENÚ
          ListTile(
            leading: const Icon(Icons.home, color: Colors.white),
            title: const Text("Inicio", style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.history,
              color: Colors.white,
            ), // ICONO DE RELOJ
            title: const Text(
              "Mis Pedidos",
              style: TextStyle(color: Colors.white),
            ),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              // Navega a la página de pedidos
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrdersPage()),
              );
            },
          ),

          const Spacer(), // Empuja lo siguiente al final

          const Divider(color: Colors.grey),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text(
              "Cerrar Sesión",
              style: TextStyle(color: Colors.redAccent),
            ),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              // El main.dart detectará la salida y cambiará al Login automáticamente
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
