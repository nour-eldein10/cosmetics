import 'package:cosmetics/views/home/pages/cartpage/utils/providers/cart_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../core/ui/app_image.dart';
import 'package:flutter/material.dart';
import '../../cartpage/utils/models/product.dart';
import 'dart:convert';

class HomeGridView extends StatefulWidget {
  const HomeGridView({super.key});

  @override
  State<HomeGridView> createState() => _HomeGridViewState();
}

class _HomeGridViewState extends State<HomeGridView> {
  List<Product> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      // This is your API data - in production, you would fetch this from API
      final jsonData = '''
        [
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
        ]
      ''';

      final List<dynamic> data = json.decode(jsonData);
      
      setState(() {
        _products = data.map((json) => Product.fromJson({
          'id': json['id'],
          'name': json['name'],
          'description': json['description'],
          'price': json['price'],
          'stock': json['stock'],
          'image': json['imageUrl'] ?? 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
          'category': 'makeup',
          'categoryId': json['categoryId'],
        })).toList();
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading products: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.only(bottom: 100.r),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 176 / 237,
      ),
      shrinkWrap: true,
      itemCount: _products.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _Item(
          product: _products[index],
        );
      },
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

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
                child: AppImage(
                  fit: BoxFit.cover,
                  image: product.image ?? 'https://images.satu.kz/186949256_w200_h200_athe-authentic-lip.jpg',
                  width: double.infinity,
                  height: 140.h,
                ),
              ),
              // Add to Cart Button
              GestureDetector(
                onTap: () {
                  cartProvider.addToCart(product.id);

                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} added to cart!'),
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
                  child: AppImage(
                    image: 'home_card.svg',
                    height: 16.h,
                    width: 16.w,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            product.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5.h),
          Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: TextStyle(
              color: const Color(0xff70839C),
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}