// FILE: lib/views/home/pages/homepage/home_service.dart
import 'package:dio/dio.dart';

class HomeService {
  final Dio dio;

  HomeService({required this.dio});

  // Add your API methods here
  Future<dynamic> getHomeData() async {
    try {
      final response = await dio.get('/your-endpoint');
      return response.data;
    } catch (e) {
      throw Exception('Failed to load home data: $e');
    }
  }
}