import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:prueba1/pages/home_page.dart';
import 'package:prueba1/pages/login_Page.dart'; // Asegúrate de que este nombre sea exacto a tu archivo
import 'pages/login_Page.dart'; // Verifica que la ruta y las mayúsculas coincidan

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // TUS CREDENCIALES EXACTAS
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyBhoewF6ffmbPUZTLoTJIHoe7aHZUwsfas",
        authDomain: "proyectouno-e377a.firebaseapp.com",
        projectId: "proyectouno-e377a",
        storageBucket: "proyectouno-e377a.firebasestorage.app",
        messagingSenderId: "213209206632",
        appId: "1:213209206632:web:97c5d29f1ea577d9ce90dd",
        measurementId: "G-QQYCXNEN04",
      ),
    );
  } catch (e) {
    print("Error conectando Firebase: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Inventario',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      // AQUÍ ESTÁ LA SOLUCIÓN: El "StreamBuilder" es el portero
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // 1. Si está cargando, muestra un círculo
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // 2. Si hay error, muéstralo
          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(child: Text("Error de autenticación")),
            );
          }

          // 3. SI HAY DATOS (Usuario Logueado) -> Ve al Home
          if (snapshot.hasData) {
            return const HomePage();
          }

          // 4. SI NO HAY DATOS (Nadie Logueado) -> Ve al Login
          return const LoginPage();
        },
      ),
    );
  }
}
