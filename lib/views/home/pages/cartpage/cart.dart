// FILE: lib/views/home/pages/cartpage/cart.dart
import 'package:cosmetics/views/home/pages/cartpage/utils/providers/cart_provider.dart';
import 'package:cosmetics/views/home/view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:cosmetics/core/logic/api_model.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    // Load cart when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartProvider>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        backgroundColor: const Color(0xffD9D9D9),
        actions: [
          Consumer<CartProvider>(
            builder: (context, provider, _) {
              if (provider.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _showClearCartDialog(context, provider),
                  tooltip: 'Clear Cart',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Container(
        color: const Color(0xffD9D9D9),
        child: Consumer<CartProvider>(
          builder: (context, provider, _) {
            // Show error message if exists (non-blocking)
            if (provider.error != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(provider.error!),
                      backgroundColor: Colors.red,
                      action: SnackBarAction(
                        label: 'Dismiss',
                        textColor: Colors.white,
                        onPressed: () => provider.clearError(),
                      ),
                      duration: const Duration(seconds: 4),
                    ),
                  );
                  provider.clearError();
                }
              });
            }

            // Loading State (initial load)
            if (provider.isLoading && provider.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            // Empty Cart State
            if (provider.isEmpty) {
              return _buildEmptyCart();
            }

            // Cart with Items
            return Column(
              children: [
                // Cart Items List
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => provider.refresh(),
                    child: ListView.builder(
                      padding: EdgeInsets.all(16.r),
                      itemCount: provider.items.length,
                      itemBuilder: (context, index) {
                        final item = provider.items[index];
                        return CartItemCard(
                          item: item,
                          onIncrement: () async {
                            await provider.incrementQuantity(item.productId);
                          },
                          onDecrement: () async {
                            await provider.decrementQuantity(item.productId);
                          },
                          onRemove: () => _showRemoveItemDialog(
                            context,
                            provider,
                            item,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Loading Overlay (for background operations)
                if (provider.isLoading)
                  const LinearProgressIndicator(),

                // Cart Summary
                _buildCartSummary(provider),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100.sp,
            color: Colors.grey[300],
          ),
          SizedBox(height: 16.h),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add some products to get started',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[500],
            ),
          ),
          SizedBox(height: 24.h),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const HomeView()),
            ),
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text('Start Shopping'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffD75D72),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: 32.w,
                vertical: 12.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary(CartProvider provider) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Item Count
            _buildSummaryRow(
              'Items (${provider.itemCount})',
              '${provider.totalItems} total',
              isSubtext: true,
            ),
            
            SizedBox(height: 8.h),
            
            // Subtotal
            _buildSummaryRow(
              'Subtotal',
              '\$${provider.subtotal.toStringAsFixed(2)}',
            ),
            
            // Tax (if applicable)
            if (provider.tax > 0) ...[
              SizedBox(height: 8.h),
              _buildSummaryRow(
                'Tax',
                '\$${provider.tax.toStringAsFixed(2)}',
              ),
            ],
            
            // Shipping (if applicable)
            if (provider.shipping > 0) ...[
              SizedBox(height: 8.h),
              _buildSummaryRow(
                'Shipping',
                '\$${provider.shipping.toStringAsFixed(2)}',
              ),
            ],
            
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Divider(height: 1.h, thickness: 1),
            ),
            
            // Total
            _buildSummaryRow(
              'Total',
              '\$${provider.total.toStringAsFixed(2)}',
              isBold: true,
              valueColor: const Color(0xffD75D72),
            ),
            
            SizedBox(height: 16.h),
            
            // Checkout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: provider.isLoading
                    ? null
                    : () {
                        _proceedToCheckout(context, provider);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD75D72),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  disabledBackgroundColor: Colors.grey[300],
                ),
                child: provider.isLoading
                    ? SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Proceed to Checkout',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
    bool isSubtext = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16.sp : 14.sp,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isSubtext ? Colors.grey[600] : Colors.grey[700],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 18.sp : (isSubtext ? 12.sp : 16.sp),
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: valueColor ?? (isBold ? const Color(0xffD75D72) : Colors.black87),
          ),
        ),
      ],
    );
  }

  void _showRemoveItemDialog(
    BuildContext context,
    CartProvider provider,
    CartItem item,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Item'),
        content: Text('Remove "${item.productName}" from cart?'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.removeFromCart(item.productId);
              
              if (mounted && success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Item removed from cart'),
                    duration: const Duration(seconds: 2),
                    backgroundColor: const Color(0xffD75D72),
                  ),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  void _showClearCartDialog(BuildContext context, CartProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cart'),
        content: const Text('Are you sure you want to remove all items?'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.clearCart();
              
              if (mounted && success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Cart cleared'),
                    duration: const Duration(seconds: 2),
                    backgroundColor: const Color(0xffD75D72),
                  ),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  void _proceedToCheckout(BuildContext context, CartProvider provider) {
    // TODO: Implement checkout navigation
    // For now, show a coming soon message
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Checkout'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your order summary:'),
            SizedBox(height: 12.h),
            Text('Items: ${provider.itemCount}'),
            Text('Total: \$${provider.total.toStringAsFixed(2)}'),
            SizedBox(height: 12.h),
            const Text(
              'Checkout feature coming soon!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

/// Cart Item Card Widget
class CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: item.imageUrl != null
                  ? Image.network(
                      item.imageUrl!,
                      width: 80.w,
                      height: 80.h,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _buildImagePlaceholder(),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return _buildImagePlaceholder();
                      },
                    )
                  : _buildImagePlaceholder(),
            ),
            
            SizedBox(width: 12.w),
            
            // Product Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    item.productName,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  SizedBox(height: 6.h),
                  
                  // Category (if available)
                  if (item.category != null) ...[
                    Text(
                      item.category!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4.h),
                  ],
                  
                  // Price per item
                  Row(
                    children: [
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        ' each',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 4.h),
                  
                  // Item total
                  Text(
                    '\$${item.totalPrice.toStringAsFixed(2)} total',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xffD75D72),
                    ),
                  ),
                  
                  SizedBox(height: 10.h),
                  
                  // Quantity Controls
                  Row(
                    children: [
                      // Decrement Button
                      _buildQuantityButton(
                        icon: Icons.remove,
                        onPressed: onDecrement,
                        disabled: item.quantity <= 1,
                      ),
                      
                      // Quantity
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 12.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          item.quantity.toString(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      
                      // Increment Button
                      _buildQuantityButton(
                        icon: Icons.add,
                        onPressed: onIncrement,
                      ),
                      
                      const Spacer(),
                      
                      // Remove Button
                      IconButton(
                        onPressed: onRemove,
                        icon: const Icon(Icons.delete_outline),
                        color: Colors.red,
                        iconSize: 22.sp,
                        tooltip: 'Remove item',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 80.w,
      height: 80.h,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Icon(
        Icons.image,
        size: 40.sp,
        color: Colors.grey[400],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool disabled = false,
  }) {
    return InkWell(
      onTap: disabled ? null : onPressed,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: disabled ? Colors.grey[300] : const Color(0xffD75D72),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          size: 18.sp,
          color: Colors.white,
        ),
      ),
    );
  }
}