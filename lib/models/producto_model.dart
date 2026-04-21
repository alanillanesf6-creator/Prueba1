class ProductoModel {
  final String id;
  final String nombre;
  final String marca;
  final double precio;
  final double precioAnterior;
  final String imagenUrl;
  final String idCategoria;

  ProductoModel({
    required this.id,
    required this.nombre,
    required this.marca,
    required this.precio,
    required this.precioAnterior,
    required this.imagenUrl,
    required this.idCategoria,
  });

  factory ProductoModel.fromFirestore(String id, Map<String, dynamic> data) {
    return ProductoModel(
      id: id,
      nombre: data['nombre'] ?? '',
      marca: data['marca'] ?? 'Generico',
      precio: (data['precio'] ?? 0).toDouble(),
      precioAnterior: (data['precioAnterior'] ?? 0).toDouble(),
      imagenUrl: data['imagenUrl'] ?? '',
      idCategoria: data['idCategoria'] ?? '',
    );
  }
}
