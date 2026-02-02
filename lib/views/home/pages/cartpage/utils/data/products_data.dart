import '../models/product.dart';

class ProductsData {
  static final List<Product> allProducts = [
    Product(
      id: 1,
      name: 'Note Cosmetics',
      description: 'Ultra rich mascara for lashes',
      price: 350,
      image: 'mascara.png', // Replace with your actual image
      category: 'makeup',
    ),
    Product(
      id: 2,
      name: 'ARTDECO',
      description: 'Bronzer - 02',
      price: 490,
      image: 'bronzer.png', // Replace with your actual image
      category: 'makeup',
    ),
    Product(
      id: 3,
      name: 'Fendi',
      description: 'Lipstick - shade 9',
      price: 260,
      image: 'lipstick.png', // Replace with your actual image
      category: 'makeup',
    ),
    Product(
      id: 4,
      name: 'Channel',
      description: 'L\'eau de perfum N5',
      price: 15000,
      image: 'perfume.png', // Replace with your actual image
      category: 'fragrance',
    ),
    Product(
      id: 5,
      name: 'Dior',
      description: 'Foundation - Beige',
      price: 890,
      image: 'foundation.png', // Replace with your actual image
      category: 'makeup',
    ),
    Product(
      id: 6,
      name: 'MAC',
      description: 'Matte Lipstick - Ruby Woo',
      price: 420,
      image: 'mac_lipstick.png', // Replace with your actual image
      category: 'makeup',
    ),
    Product(
      id: 7,
      name: 'La Mer',
      description: 'Moisturizing Cream',
      price: 2500,
      image: 'cream.png', // Replace with your actual image
      category: 'skincare',
    ),
    Product(
      id: 8,
      name: 'Estée Lauder',
      description: 'Advanced Night Repair',
      price: 1800,
      image: 'serum.png', // Replace with your actual image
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