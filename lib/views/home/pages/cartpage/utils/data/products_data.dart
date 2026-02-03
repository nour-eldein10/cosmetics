// FILE: lib/data/products_data.dart
import '../models/product.dart';

class ProductsData {
  static final List<Product> allProducts = [
    Product(
      id: 1,
      name: 'Face tint / lip tint',
      description: '',
      price: 44.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'makeup',
    ),
    Product(
      id: 2,
      name: 'Athe Red lipstick',
      description: '',
      price: 60.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'makeup',
    ),
    Product(
      id: 3,
      name: 'Mascara for lashes',
      description: '',
      price: 673.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'makeup',
    ),
    Product(
      id: 4,
      name: 'Blemish cover',
      description: '',
      price: 23.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'makeup',
    ),
    Product(
      id: 5,
      name: 'IDYLL Perfume',
      description: '',
      price: 43.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'fragrance',
    ),
    Product(
      id: 6,
      name: 'Hand Cream',
      description: '',
      price: 26.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'skincare',
    ),
    Product(
      id: 7,
      name: 'Pink Lipstick',
      description: '',
      price: 96.99,
      image: 'https://img.joomcdn.net/307c7497a72f45db4cd241c998ca272a6efa670e_original.jpeg',
      category: 'makeup',
    ),
    Product(
      id: 8,
      name: 'Cleansing Foam',
      description: '',
      price: 65.99,
      image: 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
      category: 'skincare',
    ),
  ];

  static List<Product> getProductsByCategory(String category) {
    return allProducts.where((product) => product.category == category).toList();
  }

  static Product? getProductById(int id) {
    try {
      return allProducts.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}