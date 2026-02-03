import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Base API client for all network requests
class ApiClient {
  static const String baseUrl = 'http://www.cosmatics.growfet.com';
  
  late final Dio _dio;
  
  // Getter to expose the Dio instance
  Dio get dio => _dio;  // FIXED: Return _dio, not null
  
  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    // Add interceptors for logging and token handling
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add token to requests if available
          final token = _getStoredToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          
          if (kDebugMode) {
            print('🚀 REQUEST[${options.method}] => ${options.path}');
            print('Headers: ${options.headers}');
            if (options.data != null) print('Data: ${options.data}');
          }
          
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print('✅ RESPONSE[${response.statusCode}] => ${response.requestOptions.path}');
            print('Data: ${response.data}');
          }
          return handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            print('❌ ERROR[${error.response?.statusCode}] => ${error.requestOptions.path}');
            print('Message: ${error.message}');
            print('Response: ${error.response?.data}');
          }
          return handler.next(error);
        },
      ),
    );
  }
  
  /// Get stored JWT token (implement your storage logic)
  String? _getStoredToken() {
    // TODO: Implement token retrieval from secure storage
    return null;
  }
  
  /// Set token for authenticated requests
  void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }
  
  /// Clear token
  void clearToken() {
    _dio.options.headers.remove('Authorization');
  }
  
  // HTTP Methods (you can use these or use dio.get() directly)
  
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  
  // ... rest of your methods (post, put, delete)
  
  ApiException _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 408,
        );
      
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message = error.response?.data?['message'] ?? 
                       error.response?.data?['error'] ?? 
                       'An error occurred';
        return ApiException(
          message: message,
          statusCode: statusCode,
        );
      
      case DioExceptionType.cancel:
        return ApiException(
          message: 'Request cancelled',
          statusCode: 0,
        );
      
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection. Please check your network.',
          statusCode: 0,
        );
      
      default:
        return ApiException(
          message: error.message ?? 'An unexpected error occurred',
          statusCode: 0,
        );
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;
  
  ApiException({
    required this.message,
    required this.statusCode,
  });
  
  @override
  String toString() => message;
}