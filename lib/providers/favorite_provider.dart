import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Product> _favorite = [];

  List<Product> get favorites => _favorite;

  bool isFavorite(int productId) {
    return _favorite.any(
      (product) => product.id == productId,
    );
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favorite.removeWhere(
        (item) => item.id == product.id,
      );
    } else {
      _favorite.add(product);
    }

    notifyListeners();
  }
}