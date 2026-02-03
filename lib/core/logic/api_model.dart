// FILE: lib/core/logic/api_model.dart
// Data models for API responses

/// Product model (updated to match your API structure)
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String? imageUrl;
  final int? categoryId;
  
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    this.imageUrl,
    this.categoryId,
  });

  /// Calculate final price (no discount in your current API)
  double get finalPrice => price;

  /// Check if product is in stock
  bool get inStock => stock > 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] is String ? double.tryParse(json['price']) : json['price']?.toDouble()) ?? 0.0,
      stock: json['stock'] ?? 0,
      imageUrl: json['imageUrl'] ?? json['image'],
      categoryId: json['categoryId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
    };
  }
}

/// Cart Item model (simplified for your needs)
class CartItem {
  final int productId;
  final String productName;
  final double price;
  final int quantity;
  final String? imageUrl;
  final String? category;
  final DateTime? addedAt;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.imageUrl,
    this.category,
    this.addedAt,
  });

  /// Calculate total price for this cart item
  double get totalPrice => price * quantity;

  /// Get final unit price
  double get finalPrice => price;
  
  /// Check if item has discount (none in your current API)
  bool get hasDiscount => false;
  
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? json['name'] ?? '',
      price: (json['price'] is String ? double.tryParse(json['price']) : json['price']?.toDouble()) ?? 0.0,
      quantity: json['quantity'] ?? 1,
      imageUrl: json['imageUrl'] ?? json['image'],
      category: json['category'] ?? 'makeup',
      addedAt: json['addedAt'] != null 
          ? DateTime.tryParse(json['addedAt']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
      'category': category,
      'addedAt': addedAt?.toIso8601String(),
    };
  }

  /// Create CartItem from Product
  factory CartItem.fromProduct(Product product, {int quantity = 1}) {
    return CartItem(
      productId: product.id,
      productName: product.name,
      price: product.price,
      quantity: quantity,
      imageUrl: product.imageUrl,
      category: 'makeup', // Default category
      addedAt: DateTime.now(),
    );
  }
  
  /// Create a copy with updated fields
  CartItem copyWith({
    int? productId,
    String? productName,
    double? price,
    int? quantity,
    String? imageUrl,
    String? category,
    DateTime? addedAt,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}