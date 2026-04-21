class UserModel {
  final String nombre;
  final String ci;
  final String direccion;
  final String telefono; // <--- Esto es lo que falta
  final String email;
  final String rol;

  UserModel({
    required this.nombre,
    required this.ci,
    required this.direccion,
    required this.telefono,
    required this.email,
    required this.rol,
  });

  // Esto es para que Firebase sepa cómo guardarlo
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'ci': ci,
      'direccion': direccion,
      'telefono': telefono,
      'email': email,
      'rol': rol,
    };
  }
}
