import 'package:flutter/material.dart';

class Product {
  final String nama, deskripsi;

  Product(this.nama, this.deskripsi);
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;
  int get totalItems => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }
}
