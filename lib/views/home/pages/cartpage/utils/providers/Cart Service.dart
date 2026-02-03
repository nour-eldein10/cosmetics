// FILE: lib/views/home/pages/cartpage/utils/providers/cart_service.dart
import 'package:dio/dio.dart';

class CartService {
  final Dio dio;

  CartService({required this.dio});

  // Add your cart API methods here
  Future<dynamic> getCart() async {
    try {
      final response = await dio.get('/cart');
      return response.data;
    } catch (e) {
      throw Exception('Failed to load cart: $e');
    }
  }

  Future<dynamic> addToCart(int productId) async {
    try {
      final response = await dio.post('/cart/add', data: {
        'product_id': productId,
      });
      return response.data;
    } catch (e) {
      throw Exception('Failed to add to cart: $e');
    }
  }
}