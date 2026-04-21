import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prueba1/models/user_model.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- OBTENER USUARIO ACTUAL ---
  User? get currentUser => _auth.currentUser;

  // --- INICIAR SESIÓN ---
  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      _handleAuthErrors(e);
      return null;
    }
  }

  // --- REGISTRO COMPLETO (Auth + Firestore) ---
  Future<User?> register({
    required String nombre,
    required String ci,
    required String direccion,
    required String telefono, // <--- Agregado
    required String email,
    required String password,
    String rol = 'Cliente',
  }) async {
    try {
      // 1. Crear el usuario en Firebase Auth
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      if (user != null) {
        // 2. Crear el modelo con TODOS los datos
        UserModel userModel = UserModel(
          nombre: nombre,
          ci: ci,
          direccion: direccion,
          telefono: telefono, // <--- Agregado al modelo
          email: email,
          rol: rol,
        );

        // 3. Guardar en Firestore usando el UID de Auth
        await _db.collection('usuarios').doc(user.uid).set(userModel.toMap());
      }

      return user;
    } on FirebaseAuthException catch (e) {
      _handleAuthErrors(e);
      return null;
    } catch (e) {
      print("Error inesperado: $e");
      return null;
    }
  }

  // --- CERRAR SESIÓN ---
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // --- MANEJO DE ERRORES CENTRALIZADO ---
  void _handleAuthErrors(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        print('Email no válido');
        break;
      case 'wrong-password':
        print('Contraseña incorrecta');
        break;
      case 'email-already-in-use':
        print('El email ya está en uso');
        break;
      case 'weak-password':
        print('La contraseña es muy débil');
        break;
      default:
        print('Error de Firebase: ${e.message}');
    }
  }
}
