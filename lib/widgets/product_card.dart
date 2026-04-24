import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../screens/product_details_screen.dart';
import '../providers/wishlist_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool showAddToCart;

  const ProductCard({super.key, required this.product, this.showAddToCart = false});

  String _formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(count >= 10000 ? 0 : 1)}K';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with wishlist overlay
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      child: Hero(
                        tag: 'product_${product.id}',
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (ctx, error, stackTrace) =>
                              Center(child: Icon(Icons.image, color: Colors.grey.shade300, size: 40)),
                        ),
                      ),
                    ),
                  ),
                  // Wishlist heart
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Consumer<WishlistProvider>(
                      builder: (context, wishlist, child) {
                        final isFav = wishlist.isFavorite(product.id);
                        return GestureDetector(
                          onTap: () => wishlist.toggleFavorite(product),
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(220),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 4),
                              ],
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.grey.shade600,
                              size: 18,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Discount badge
                  if (product.discount > 0)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFCC0C39),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          '${product.discount.toInt()}% off',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Product info
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Expanded(
                      child: Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: Color(0xFF0F1111), height: 1.3),
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Rating
                    Row(
                      children: [
                        ...List.generate(5, (i) {
                          if (i < product.rating.floor()) {
                            return const Icon(Icons.star, color: Color(0xFFFFA41C), size: 14);
                          } else if (i == product.rating.floor() && product.rating % 1 >= 0.5) {
                            return const Icon(Icons.star_half, color: Color(0xFFFFA41C), size: 14);
                          }
                          return const Icon(Icons.star_border, color: Color(0xFFFFA41C), size: 14);
                        }),
                        const SizedBox(width: 3),
                        Text(
                          _formatReviewCount(product.reviewCount),
                          style: const TextStyle(fontSize: 11, color: Color(0xFF007185)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Price
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('₹', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        Text(
                          product.price.toStringAsFixed(0),
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    if (product.originalPrice > product.price) ...[
                      const SizedBox(height: 1),
                      Row(
                        children: [
                          Text(
                            'M.R.P.: ',
                            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                          ),
                          Text(
                            '₹${product.originalPrice.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey.shade600,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ],
                    // Prime badge
                    if (product.isPrime)
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Row(
                          children: [
                            Icon(Icons.check, color: Color(0xFFFFA41C), size: 12),
                            SizedBox(width: 1),
                            Text(
                              'prime',
                              style: TextStyle(
                                color: Color(0xFF1A98FF),
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
