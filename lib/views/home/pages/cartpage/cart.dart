import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/ui/app_image.dart';
import 'utils/providers/cart_provider.dart';
class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        final cartItems = cartProvider.items;
        final isEmpty = cartItems.isEmpty;

        return Scaffold(
          backgroundColor: const Color(0xffE8E4E1),
          appBar: AppBar(
            title: Center(
              child: Text(
                'My Cart',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                  color: const Color(0xff4A4458),
                ),
              ),
            ),
            backgroundColor: const Color(0xffE8E4E1),
            elevation: 0,
            centerTitle: false,
            actions: [
              ElevatedButton(
child: Icon(Icons.shopping_cart_checkout, color: Colors.purple),
          //  child: AppImage(
          //   image:  'assets/images/splash_logo_two.png', width: 20.r, height:23.r ),
                onPressed: () {},
              ),
            ],
          ),
          body: Column(
            children: [
              // Item count
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 8.r),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'You have ${cartItems.length} ${cartItems.length == 1 ? 'product' : 'products'} in your cart',
                    style: TextStyle(
                      color: const Color(0xff8E8EA9),
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),

              // Cart items or empty state
              Expanded(
                child: isEmpty
                    ? _buildEmptyCart(context)
                    : _buildCartList(context, cartProvider),
              ),

              // Total and checkout button
              if (!isEmpty) _buildCheckoutSection(context, cartProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100.sp,
            color: const Color(0xffC4C4C4),
          ),
          SizedBox(height: 20.h),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xff434C6D),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add some products to get started!',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xff8E8EA9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartList(BuildContext context, CartProvider cartProvider) {
    return ListView.builder(
      padding: EdgeInsets.all(16.r),
      itemCount: cartProvider.items.length,
      itemBuilder: (context, index) {
        final cartItem = cartProvider.items[index];
        return _CartItemWidget(
          cartItem: cartItem,
          onRemove: () {
            cartProvider.removeFromCart(cartItem.product.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${cartItem.product.name} removed from cart'),
                duration: const Duration(milliseconds: 800),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
          onQuantityChanged: (change) {
            cartProvider.updateQuantity(cartItem.product.id, change);
          },
        );
      },
    );
  }

  Widget _buildCheckoutSection(BuildContext context, CartProvider cartProvider) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Subtotal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subtotal:',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xff8E8EA9),
                  ),
                ),
                Text(
                  '${cartProvider.totalPrice.toInt()} EGP',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff434C6D),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            // Shipping
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shipping:',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xff8E8EA9),
                  ),
                ),
                Text(
                  'Free',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            Divider(height: 24.h),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total:',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff434C6D),
                  ),
                ),
                Text(
                  '${cartProvider.totalPrice.toInt()} EGP',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xffD75D72),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Checkout button
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Proceeding to checkout...'),
                      backgroundColor: const Color(0xffD75D72),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
                child: Text(
                  'Proceed to Checkout',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartItemWidget extends StatelessWidget {
  final dynamic cartItem;
  final VoidCallback onRemove;
  final Function(int) onQuantityChanged;

  const _CartItemWidget({
    required this.cartItem,
    required this.onRemove,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.r),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Delete button
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: onRemove,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(
              minWidth: 36.r,
              minHeight: 36.r,
            ),
          ),
          SizedBox(width: 8.r),

          // Product image
          Container(
            width: 80.r,
            height: 80.r,
            decoration: BoxDecoration(
              color: const Color(0xffF5F5F5),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AppImage(
                image: cartItem.product.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12.r),

          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff4A4458),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  cartItem.product.description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xff8E8EA9),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),
                Text(
                  '${cartItem.product.price.toInt()} EGP',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xffD75D72),
                  ),
                ),
              ],
            ),
          ),

          // Quantity controls
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffF5F5F5),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, size: 18),
                  onPressed: () => onQuantityChanged(-1),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(
                    minWidth: 32.r,
                    minHeight: 32.r,
                  ),
                ),
                Container(
                  width: 28.r,
                  alignment: Alignment.center,
                  child: Text(
                    '${cartItem.quantity}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff434C6D),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 18),
                  onPressed: () => onQuantityChanged(1),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(
                    minWidth: 32.r,
                    minHeight: 32.r,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}