import 'package:cosmetics/views/home/pages/homepage/widgets/card.dart';
import 'package:flutter/material.dart';

class _CategoriesView extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {'name': 'Skincare', 'image': 'assets/images/skincare.jpg'},
    {'name': 'Makeup', 'image': 'assets/images/makeup.jpg'},
    {'name': 'Haircare', 'image': 'assets/images/haircare.jpg'},
    {'name': 'Fragrance', 'image': 'assets/images/fragrance.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return CustomCard(
            title: categories[index]['name']!,
            imagePath: categories[index]['image']!,
            onTap: () {
              print('Tapped ${categories[index]['name']}');
            },
          );
        },
      ),
    );
  }
}