import 'package:flutter/material.dart';
import 'product.dart';

class CounterProvider extends ChangeNotifier {

  List<Product> products = [
    Product(name: "Notebook", price: 3500),
    Product(name: "Mouse", price: 120),
    Product(name: "Teclado", price: 250),
    Product(name: "Monitor", price: 900),
  ];

  void toggleFavorite(Product product) {
    product.favorite = !product.favorite;
    notifyListeners();
  }

}