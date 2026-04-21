import 'package:flutter/material.dart';

class CategoriaModel {
  final String id;
  final String nombre;
  final IconData icono;

  CategoriaModel({required this.id, required this.nombre, required this.icono});

  factory CategoriaModel.fromFirestore(String id, Map<String, dynamic> data) {
    return CategoriaModel(
      id: id,
      nombre: data['nombre'] ?? '',
      icono: _mapIcon(data['nombre']),
    );
  }

  static IconData _mapIcon(String? nombre) {
    switch (nombre?.toLowerCase()) {
      case 'tech':
        return Icons.devices;
      case 'home':
        return Icons.home_outlined;
      case 'fashion':
        return Icons.checkroom;
      default:
        return Icons.category;
    }
  }
}
