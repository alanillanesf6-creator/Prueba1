import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Importante
import 'firebase_options.dart'; // El archivo que generó el comando
import 'package:prueba1/pages/login_page.dart';

void main() async {
  // 1. Asegura que los widgets estén inicializados
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializa Firebase usando el archivo automático
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cripto Vault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.yellow,
      ),
      home: const LoginPage(),
    );
  }
}
