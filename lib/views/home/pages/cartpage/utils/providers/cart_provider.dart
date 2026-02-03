// FILE: lib/views/home/pages/cartpage/utils/providers/cart_provider.dart
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _cartItems = [];
  bool _isLoading = false;
  String? _error;
  
  List<Map<String, dynamic>> get items => _cartItems;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isEmpty => _cartItems.isEmpty;
  bool get isNotEmpty => _cartItems.isNotEmpty;
  int get itemCount => _cartItems.length;
  
  /// Get total quantity of all items
  int get totalItems {
    return _cartItems.fold<int>(0, (sum, item) => sum + (item['quantity'] as int));
  }
  
  /// Calculate subtotal
  double get subtotal {
    return _cartItems.fold<double>(0.0, (sum, item) => 
      sum + ((item['price'] as num).toDouble() * (item['quantity'] as int)));
  }
  
  /// Get total (same as subtotal unless tax/shipping added)
  double get total => subtotal;
  
  /// Get cart item by product ID
  Map<String, dynamic>? getItemByProductId(int productId) {
    try {
      return _cartItems.firstWhere((item) => item['productId'] == productId);
    } catch (e) {
      return null;
    }
  }
  
  /// Check if product is in cart
  bool isInCart(int productId) {
    return _cartItems.any((item) => item['productId'] == productId);
  }

  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      // For now, just initialize empty cart
      // In production, load from local storage or API
      _cartItems = [];
      _error = null;
    } catch (e) {
      _error = 'Failed to load cart: $e';
      print(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(int productId, {String? productName, double? price, String? imageUrl}) async {
    try {
      // Check if product already in cart
      final existingItemIndex = _cartItems.indexWhere((item) => item['productId'] == productId);
      
      if (existingItemIndex != -1) {
        // Increment quantity
        final existingItem = _cartItems[existingItemIndex];
        _cartItems[existingItemIndex] = {
          ...existingItem,
          'quantity': (existingItem['quantity'] as int) + 1,
        };
      } else {
        // Add new item with minimal required fields
        final newItem = {
          'productId': productId,
          'productName': productName ?? 'Product $productId',
          'price': price ?? 0.0,
          'quantity': 1,
          'imageUrl': imageUrl ?? '',
        };
        _cartItems.add(newItem);
      }
      
      // IMPORTANT: Notify listeners after adding
      notifyListeners();
      
    } catch (e) {
      _error = 'Failed to add to cart: $e';
      print(_error);
      notifyListeners();
    }
  }

  Future<void> incrementQuantity(int productId) async {
    try {
      final index = _cartItems.indexWhere((item) => item['productId'] == productId);
      if (index != -1) {
        final item = _cartItems[index];
        _cartItems[index] = {
          ...item,
          'quantity': (item['quantity'] as int) + 1,
        };
        notifyListeners();
      }
    } catch (e) {
      _error = 'Failed to update quantity: $e';
      print(_error);
      notifyListeners();
    }
  }

  Future<void> decrementQuantity(int productId) async {
    try {
      final index = _cartItems.indexWhere((item) => item['productId'] == productId);
      if (index != -1) {
        final item = _cartItems[index];
        final int currentQuantity = item['quantity'] as int;
        if (currentQuantity > 1) {
          _cartItems[index] = {
            ...item,
            'quantity': currentQuantity - 1,
          };
          notifyListeners();
        } else {
          // Remove item if quantity becomes 0
          await removeFromCart(productId);
        }
      }
    } catch (e) {
      _error = 'Failed to update quantity: $e';
      print(_error);
      notifyListeners();
    }
  }

  Future<bool> removeFromCart(int productId) async {
    try {
      _cartItems.removeWhere((item) => item['productId'] == productId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to remove from cart: $e';
      print(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> clearCart() async {
    try {
      _cartItems.clear();
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to clear cart: $e';
      print(_error);
      notifyListeners();
      return false;
    }
  }

  Future<void> refresh() async {
    await loadCart();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}