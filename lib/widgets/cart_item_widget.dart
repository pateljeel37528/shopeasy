import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';

class CartItemWidget extends StatelessWidget {
  final String id;
  final String productId;
  final double price;
  final double originalPrice;
  final int quantity;
  final String title;
  final String imageUrl;
  final bool isPrime;

  const CartItemWidget({
    super.key,
    required this.id,
    required this.productId,
    required this.price,
    required this.quantity,
    required this.title,
    required this.imageUrl,
    this.isPrime = true,
    this.originalPrice = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              width: 100,
              height: 100,
              color: Colors.white,
              padding: const EdgeInsets.all(4),
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (ctx, error, stackTrace) => Container(
                  color: Colors.grey.shade100,
                  child: Icon(Icons.image, size: 40, color: Colors.grey.shade400),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, height: 1.3, color: Color(0xFF0F1111)),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: const Text('In Stock', style: TextStyle(color: Color(0xFF067D62), fontSize: 11, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 4),
                if (isPrime)
                  const Row(
                    children: [
                      Icon(Icons.check, color: Color(0xFFFFA41C), size: 14),
                      SizedBox(width: 1),
                      Text('prime', style: TextStyle(color: Color(0xFF1A98FF), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 11)),
                      SizedBox(width: 6),
                      Text('FREE Delivery', style: TextStyle(fontSize: 11)),
                    ],
                  ),
                const SizedBox(height: 6),
                // Price
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('₹', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    Text(
                      price.toStringAsFixed(0),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    if (originalPrice > price) ...[
                      const SizedBox(width: 8),
                      Text(
                        '₹${originalPrice.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                // Quantity Controls + Actions
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                        color: const Color(0xFFF7F8F8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              if (quantity <= 1) {
                                Provider.of<CartProvider>(context, listen: false).removeItem(productId);
                              } else {
                                Provider.of<CartProvider>(context, listen: false).removeSingleItem(productId);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                border: Border(right: BorderSide(color: Colors.grey.shade400)),
                              ),
                              child: Icon(
                                quantity <= 1 ? Icons.delete_outline : Icons.remove,
                                size: 16,
                                color: quantity <= 1 ? const Color(0xFFCC0C39) : Colors.black87,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Text('$quantity', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          ),
                          InkWell(
                            onTap: () {
                              final cart = Provider.of<CartProvider>(context, listen: false);
                              final product = cart.items[productId]!.product;
                              cart.addItem(product);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                border: Border(left: BorderSide(color: Colors.grey.shade400)),
                              ),
                              child: const Icon(Icons.add, size: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Delete button
                    _actionChip(
                      'Delete',
                      onTap: () => Provider.of<CartProvider>(context, listen: false).removeItem(productId),
                    ),
                    const SizedBox(width: 6),
                    // Save for Later
                    _actionChip(
                      'Save for later',
                      onTap: () {
                        final cart = Provider.of<CartProvider>(context, listen: false);
                        final product = cart.items[productId]!.product;
                        Provider.of<WishlistProvider>(context, listen: false).toggleFavorite(product);
                        cart.removeItem(productId);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Saved to your Wishlist'),
                            duration: Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionChip(String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
          color: const Color(0xFFF7F8F8),
        ),
        child: Text(label, style: const TextStyle(fontSize: 11)),
      ),
    );
  }
}
