// FILE: lib/views/home/pages/homepage/home_provider.dart
import 'package:flutter/material.dart';
import 'home_service.dart';

class HomeProvider extends ChangeNotifier {
  final HomeService _homeService;
  
  bool _isLoading = false;
  List<dynamic> _products = [];
  List<dynamic> _categories = [];
  List<dynamic> _sliders = [];
  int? _selectedCategoryId;

  bool get isLoading => _isLoading;
  List<dynamic> get products => _products;
  List<dynamic> get categories => _categories;
  List<dynamic> get sliders => _sliders;
  int? get selectedCategoryId => _selectedCategoryId;

  // Filter products by category
  List<dynamic> get filteredProducts {
    if (_selectedCategoryId == null) {
      return _products;
    }
    return _products.where((product) => 
      product['categoryId'] == _selectedCategoryId).toList();
  }

  HomeProvider(this._homeService);

  Future<void> loadHomeData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load your data here
      // For now, we'll use dummy data
      await Future.delayed(const Duration(seconds: 2));
      
      // Initialize with empty data
      _products = [];
      _categories = [];
      _sliders = [];
      
    } catch (e) {
      print('Error loading home data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(int? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadHomeData();
  }
}