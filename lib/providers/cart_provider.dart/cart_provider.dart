import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/dummy_products.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _products = List.from(dummyProducts);
  final List<Product> _cart = [];
  final List<Product> _favorites = [];

  List<Product> get products => _products;
  List<Product> get cart => _cart;
  List<Product> get favorites => _favorites;

  double get totalPrice => _cart.fold(0, (sum, item) => sum + (item.price * item.quantity));

  void toggleFavorite(String productId) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index].isFavorite = !_products[index].isFavorite;
      
      if (_products[index].isFavorite) {
        if (!_favorites.any((f) => f.id == productId)) {
          _favorites.add(_products[index]);
        }
      } else {
        _favorites.removeWhere((f) => f.id == productId);
      }
      notifyListeners();
    }
  }

  void addToCart(String productId) {
    final existingItem = _cart.firstWhere(
      (item) => item.id == productId,
      orElse: () => Product(id: '', name: '', category: '', price: 0, originalPrice: 0, imageUrl: '', description: ''),
    );

    if (existingItem.id.isEmpty) {
      final product = _products.firstWhere((p) => p.id == productId);
      _cart.add(product.copyWith(quantity: 1));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cart.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  void increaseQuantity(String productId) {
    final index = _cart.indexWhere((item) => item.id == productId);
    if (index != -1) {
      _cart[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String productId) {
    final index = _cart.indexWhere((item) => item.id == productId);
    if (index != -1 && _cart[index].quantity > 1) {
      _cart[index].quantity--;
      notifyListeners();
    }
  }

  void removeFromFavorites(String productId) {
    toggleFavorite(productId);
  }

  bool isInCart(String productId) {
    return _cart.any((item) => item.id == productId);
  }

  int getCartItemQuantity(String productId) {
    final item = _cart.firstWhere(
      (item) => item.id == productId,
      orElse: () => Product(id: '', name: '', category: '', price: 0, originalPrice: 0, imageUrl: '', description: ''),
    );
    return item.id.isEmpty ? 0 : item.quantity;
  }
}