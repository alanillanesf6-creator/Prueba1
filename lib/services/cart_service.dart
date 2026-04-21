// UBICACIÓN: lib/services/cart_service.dart
import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String nombre;
  final double precio;
  int cantidad;

  CartItem({
    required this.id,
    required this.nombre,
    required this.precio,
    this.cantidad = 1,
  });
}

class CartService {
  // Singleton: Hace que el carrito sea el mismo en toda la app
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  // Lista de productos guardados
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // Agregar producto
  void agregarProducto(String id, String nombre, double precio) {
    // Si ya existe, solo sumamos la cantidad
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].cantidad++;
    } else {
      _items.add(CartItem(id: id, nombre: nombre, precio: precio));
    }
  }

  // Eliminar producto
  void eliminarProducto(String id) {
    _items.removeWhere((item) => item.id == id);
  }

  // Limpiar todo (al comprar)
  void limpiarCarrito() {
    _items.clear();
  }

  // Calcular precio total
  double obtenerTotal() {
    double total = 0;
    for (var item in _items) {
      total += item.precio * item.cantidad;
    }
    return total;
  }

  // Contar cuántos productos hay (para el icono)
  int obtenerCantidadItems() {
    int count = 0;
    for (var item in _items) {
      count += item.cantidad;
    }
    return count;
  }
}
