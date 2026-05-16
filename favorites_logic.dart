import 'package:flutter/material.dart';
import 'product_model.dart';

class FavoritesLogic extends ChangeNotifier {
  final List<Product> _favorites = [];

  List<Product> get favorites => _favorites;

  bool isFavorite(int productId) {
    return _favorites.any((item) => item.id == productId);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favorites.removeWhere((item) => item.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  void removeFavorite(int productId) {
    _favorites.removeWhere((item) => item.id == productId);
    notifyListeners();
  }
}
