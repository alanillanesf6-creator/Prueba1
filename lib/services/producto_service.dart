import 'dart:math'; // No olvides importar esto arriba
import 'package:cloud_firestore/cloud_firestore.dart';

// ... dentro de tu clase ProductoService ...

Future<void> generarProductosMasivos() async {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final Random _random = Random();

  try {
    // 1. Obtenemos todas las categorías existentes
    QuerySnapshot categoriasSnapshot = await _db.collection('categorias').get();

    print(
      "Iniciando carga de productos para ${categoriasSnapshot.docs.length} categorías...",
    );

    // 2. Recorremos cada categoría
    for (var docCategoria in categoriasSnapshot.docs) {
      String catId = docCategoria.id;
      // Intentamos obtener el nombre para que el producto tenga sentido, si no existe ponemos 'Genérico'
      String catNombre =
          (docCategoria.data() as Map<String, dynamic>)['nombre'] ?? 'Genérico';

      // 3. Creamos 5 productos para esta categoría
      for (int i = 1; i <= 5; i++) {
        // Generar precio aleatorio entre 10 y 200
        double precioAleatorio = double.parse(
          (_random.nextDouble() * 190 + 10).toStringAsFixed(2),
        );

        // Generar stock aleatorio
        int stockAleatorio = _random.nextInt(50) + 1;

        // Generar fecha de vencimiento aleatoria (entre hoy y 1 año futuro)
        DateTime fechaVencimiento = DateTime.now().add(
          Duration(days: _random.nextInt(365)),
        );

        await _db.collection('productos').add({
          'nombre': 'Producto $i de $catNombre', // Ej: Producto 1 de Lácteos
          'precio': precioAleatorio,
          'stock': stockAleatorio,
          'idCategoria': catId,
          'imagenUrl': '', // Sin imagen como pediste
          'fechaVencimiento': fechaVencimiento
              .toIso8601String(), // Formato estandar
          'activo': true,
          'descripcion': 'Producto de prueba generado automáticamente',
          'fechaCreacion': FieldValue.serverTimestamp(),
        });
      }
      print("--> 5 productos añadidos a la categoría: $catNombre");
    }

    print("¡ÉXITO! Todos los productos de prueba han sido agregados.");
  } catch (e) {
    print("Error generando productos: $e");
  }
}
