// FILE: lib/views/home/pages/homepage/homepage.dart
// Simple working home page with API integration

import 'package:cosmetics/views/home/pages/cartpage/utils/providers/cart_provider.dart';
import 'package:cosmetics/views/home/pages/homepage/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Your API data
  final List<Map<String, dynamic>> _apiProducts = [
    {
      "id": 1,
      "name": "Face tint / lip tint",
      "description": "",
      "price": 44.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 2,
      "name": "Athe Red lipstick",
      "description": "",
      "price": 60.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 3,
      "name": "Mascara for lashes",
      "description": "",
      "price": 673.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 4,
      "name": "Blemish cover",
      "description": "",
      "price": 23.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 5,
      "name": "IDYLL Perfume",
      "description": "",
      "price": 43.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 6,
      "name": "Hand Cream",
      "description": "",
      "price": 26.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    },
    {
      "id": 7,
      "name": "Pink Lipstick",
      "description": "",
      "price": 96.99,
      "stock": 100,
      "imageUrl": "https://img.joomcdn.net/307c7497a72f45db4cd241c998ca272a6efa670e_original.jpeg",
      "categoryId": null
    },
    {
      "id": 8,
      "name": "Cleansing Foam",
      "description": "",
      "price": 65.99,
      "stock": 100,
      "imageUrl": "https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg",
      "categoryId": null
    }
  ];

  @override
  void initState() {
    super.initState();
    // Load data when page opens
    Future.delayed(Duration.zero, () {
      context.read<HomeProvider>().loadHomeData();
      context.read<CartProvider>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<HomeProvider>(
          builder: (context, homeProvider, _) {
            // Show loading
            if (homeProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // Show content
            return RefreshIndicator(
              onRefresh: () async {
                await homeProvider.refresh();
                await context.read<CartProvider>().refresh();
              },
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),
                    
                    // Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search products...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                    ),
                    
                    SizedBox(height: 12.h),
                    
                    // Sliders (Optional - you can keep or remove based on your needs)
                    if (homeProvider.sliders.isNotEmpty) ...[
                      SizedBox(
                        height: 180.h,
                        child: PageView.builder(
                          itemCount: homeProvider.sliders.length,
                          itemBuilder: (context, index) {
                            final slider = homeProvider.sliders[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.r),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: Colors.grey[200],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.r),
                                child: Image.network(
                                  slider.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Center(
                                    child: Icon(Icons.image, size: 50),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                    
                    // Categories (Optional - you can keep or remove based on your needs)
                    if (homeProvider.categories.isNotEmpty) ...[
                      Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      SizedBox(
                        height: 100.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: homeProvider.categories.length,
                          itemBuilder: (context, index) {
                            final category = homeProvider.categories[index];
                            final isSelected = homeProvider.selectedCategoryId == category.id;
                            
                            return GestureDetector(
                              onTap: () {
                                homeProvider.selectCategory(
                                  isSelected ? null : category.id,
                                );
                              },
                              child: Container(
                                width: 80.w,
                                margin: EdgeInsets.only(right: 12.w),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 60.w,
                                      height: 60.h,
                                      decoration: BoxDecoration(
                                        color: isSelected 
                                            ? Colors.pink 
                                            : Colors.grey[200],
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                      child: Icon(
                                        Icons.category,
                                        color: isSelected ? Colors.white : Colors.grey,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      category.name,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: isSelected 
                                            ? FontWeight.bold 
                                            : FontWeight.normal,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                    
                    // Products Section
                    Text(
                      'Products',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    
                    // GridView using your API data
                    GridView.builder(
                      padding: EdgeInsets.only(bottom: 100.r),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 176 / 237, // Matching your HomeGridView ratio
                      ),
                      shrinkWrap: true,
                      itemCount: _apiProducts.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final product = _apiProducts[index];
                        final cartProvider = Provider.of<CartProvider>(context);
                        final isInCart = cartProvider.isInCart(product['id']);

                        return Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: const Color(0xffD9D9D9),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 10.r,
                                spreadRadius: 0,
                                offset: const Offset(0, 1),
                                blurStyle: BlurStyle.inner,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4.r),
                                    child: Image.network(
                                      product['imageUrl'] as String,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: 140.h,
                                      errorBuilder: (_, __, ___) => Container(
                                        height: 140.h,
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.image, size: 40),
                                      ),
                                    ),
                                  ),
                                  // Add to Cart Button
                                  GestureDetector(
                                    onTap: () {
                                      // Create a Product object from API data
                                      final productObj = Product(
                                        id: product['id'] as int,
                                        name: product['name'] as String,
                                        description: product['description'] as String,
                                        price: (product['price'] as num).toDouble(),
                                        image: product['imageUrl'] as String,
                                        category: 'makeup',
                                      );

                                      cartProvider.addToCart(productObj.id);

                                      // Show success message
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${product['name']} added to cart!'),
                                          duration: const Duration(milliseconds: 800),
                                          backgroundColor: const Color(0xffD75D72),
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(right: 6.r, top: 6.r),
                                      padding: EdgeInsets.all(8.r),
                                      height: 32.h,
                                      width: 32.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8.r),
                                        color: Colors.white,
                                      ),
                                      child: Icon(
                                        isInCart ? Icons.check : Icons.shopping_cart,
                                        size: 16.h,
                                        color: isInCart ? Colors.green : Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                product['name'] as String,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 5.h),
                              Text(
                                '\$${product['price']}',
                                style: TextStyle(
                                  color: const Color(0xff70839C),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Add this Product class if not already in your project
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final int stock;
  final int? categoryId;
  
  double get finalPrice => price;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    this.stock = 0,
    this.categoryId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      image: json['image'] ?? json['imageUrl'] ?? '',
      category: json['category'] ?? 'makeup',
      stock: json['stock'] ?? 0,
      categoryId: json['categoryId'],
    );
  }
}