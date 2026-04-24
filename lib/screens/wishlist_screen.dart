import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import 'product_details_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);
    final items = wishlist.items;

    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF84D8E3), Color(0xFFA6E6CE)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          title: Text(
            'Shopping List (${items.length})',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text('Your list is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  Text(
                    'Explore products and tap the heart icon\nto save them to your list.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      child: const Text('Start Shopping'),
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.only(top: 2),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 2),
              itemBuilder: (ctx, i) => _WishlistItem(product: items[i]),
            ),
    );
  }
}

class _WishlistItem extends StatelessWidget {
  final Product product;
  const _WishlistItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 100,
                height: 100,
                color: Colors.white,
                padding: const EdgeInsets.all(4),
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => Icon(Icons.image, size: 40, color: Colors.grey.shade400),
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
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
                  ),
                  child: Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, color: Color(0xFF0F1111), height: 1.3),
                  ),
                ),
                const SizedBox(height: 4),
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
                    const SizedBox(width: 4),
                    Text('${product.reviewCount}', style: const TextStyle(fontSize: 11, color: Color(0xFF007185))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('₹', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    Text(
                      product.price.toStringAsFixed(0),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    if (product.originalPrice > product.price) ...[
                      const SizedBox(width: 8),
                      Text(
                        '₹${product.originalPrice.toStringAsFixed(0)}',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600, decoration: TextDecoration.lineThrough),
                      ),
                    ],
                  ],
                ),
                if (product.isPrime)
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Row(
                      children: [
                        Icon(Icons.check, color: Color(0xFFFFA41C), size: 14),
                        SizedBox(width: 1),
                        Text('prime', style: TextStyle(color: Color(0xFF1A98FF), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 11)),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    SizedBox(
                      height: 32,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0C14B),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Provider.of<CartProvider>(context, listen: false).addItem(product);
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to Cart'), duration: Duration(seconds: 1), behavior: SnackBarBehavior.floating),
                          );
                        },
                        child: const Text('Add to Cart', style: TextStyle(fontSize: 12, color: Colors.black87)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 32,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          side: BorderSide(color: Colors.grey.shade400),
                        ),
                        onPressed: () {
                          Provider.of<WishlistProvider>(context, listen: false).toggleFavorite(product);
                        },
                        child: const Text('Delete', style: TextStyle(fontSize: 12, color: Colors.black87)),
                      ),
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
}
