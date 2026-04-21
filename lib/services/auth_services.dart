import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. Iniciar Sesión
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      // Usamos catch (e) genérico para evitar el error de JavaScriptObject en Web
      if (e is FirebaseAuthException) {
        if (e.code == 'user-not-found' ||
            e.code == 'invalid-credential' ||
            e.code == 'wrong-password') {
          throw Exception("Usuario o contraseña incorrectos.");
        } else if (e.code == 'invalid-email') {
          throw Exception("El formato del correo no es válido.");
        }
      }
      // Si el error viene de Web y no lo reconoce como FirebaseAuthException
      throw Exception("Credenciales incorrectas o usuario no registrado.");
    }
  }

  // 2. Registrar nuevo usuario
  Future<User?> signUpWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      if (e is FirebaseAuthException) {
        if (e.code == 'weak-password') {
          throw Exception("La contraseña es muy débil (mínimo 6 caracteres).");
        } else if (e.code == 'email-already-in-use') {
          throw Exception("Este correo ya está registrado.");
        }
      }
      throw Exception(
        "Error al intentar registrar el usuario. Revisa tus datos.",
      );
    }
  }

  // 3. Cerrar Sesión
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
