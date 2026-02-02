import 'package:cosmetics/views/home/pages/homepage/widgets/card.dart';
import 'package:flutter/material.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      body: Center(
        child: 
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 20,
          mainAxisAlignment: MainAxisAlignment.start,
            children: [
            
            
            Center(child: 
            
            Text('Categories View', style: TextStyle(fontSize: 24),),
                   


            
            
            
            ),
          SizedBox(height: 20,),
TextField(
  decoration: InputDecoration(
    border: OutlineInputBorder(borderRadius: BorderRadius.all(  Radius.circular(12.0),),),
    labelText: 'Search Categories',
    prefixIcon: Icon(Icons.search),
    
  ),  

)      ,
CustomCard(title: 'product1' , imagePath:'assets/images/home_product.png'),
CustomCard(title: 'product2' , imagePath:'assets/images/home_product.png'),
CustomCard(title: 'product3' , imagePath:'assets/images/home_product.png'),
CustomCard(title: 'product4' , imagePath:'assets/images/home_product.png'),
CustomCard(title: 'product5' , imagePath:'assets/images/home_product.png'),

              
              
              ],),


        )
        
           ),

    );
  }
}