import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../models/mock_data.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';
import '../providers/reviews_provider.dart';
import 'cart_screen.dart';
import 'write_review_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  String _formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(count >= 10000 ? 0 : 1)}K ratings';
    }
    return '$count ratings';
  }

  @override
  Widget build(BuildContext context) {
    final related = mockProducts.where((p) => p.category == widget.product.category && p.id != widget.product.id).toList();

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
          actions: [
            IconButton(icon: const Icon(Icons.share_outlined, size: 22), onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link copied to clipboard!'), duration: Duration(seconds: 1), behavior: SnackBarBehavior.floating),
              );
            }),
            Consumer<WishlistProvider>(
              builder: (context, wishlist, child) {
                final isFav = wishlist.isFavorite(widget.product.id);
                return IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                    size: 22,
                  ),
                  onPressed: () {
                    wishlist.toggleFavorite(widget.product);
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined, size: 22),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen())),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Image
                  Container(
                    color: Colors.white,
                    width: double.infinity,
                    height: 320,
                    padding: const EdgeInsets.all(16),
                    child: Hero(
                      tag: 'product_${widget.product.id}',
                      child: Image.network(widget.product.imageUrl, fit: BoxFit.contain, errorBuilder: (c, e, s) => const Icon(Icons.image, color: Colors.grey)),
                    ),
                  ),
                  const Divider(height: 1),

                  // Title & Rating
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Visiting ShopEasy Store...'), duration: Duration(seconds: 1), behavior: SnackBarBehavior.floating),
                            );
                          },
                          child: const Text('Visit the ShopEasy Store', style: TextStyle(color: Color(0xFF007185), fontSize: 13)),
                        ),
                        const SizedBox(height: 8),
                        Text(widget.product.title, style: const TextStyle(fontSize: 16, height: 1.4, color: Color(0xFF0F1111))),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(widget.product.rating.toString(), style: const TextStyle(color: Color(0xFF007185), fontSize: 13, fontWeight: FontWeight.w500)),
                            const SizedBox(width: 4),
                            ...List.generate(5, (i) {
                              if (i < widget.product.rating.floor()) {
                                return const Icon(Icons.star, color: Color(0xFFFFA41C), size: 18);
                              } else if (i == widget.product.rating.floor() && widget.product.rating % 1 > 0) {
                                return const Icon(Icons.star_half, color: Color(0xFFFFA41C), size: 18);
                              }
                              return const Icon(Icons.star_border, color: Color(0xFFFFA41C), size: 18);
                            }),
                            const SizedBox(width: 8),
                            Text(
                              _formatReviewCount(widget.product.reviewCount),
                              style: const TextStyle(color: Color(0xFF007185), fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Price Section
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (widget.product.discount > 0)
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Text(
                                  '-${widget.product.discount.toInt()}%',
                                  style: const TextStyle(fontSize: 26, color: Color(0xFFCC0C39), fontWeight: FontWeight.w500),
                                ),
                              ),
                            const Text('₹', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                            Text(
                              widget.product.price.toStringAsFixed(0),
                              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        if (widget.product.originalPrice > widget.product.price) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text('M.R.P.: ', style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                              Text(
                                '₹${widget.product.originalPrice.toStringAsFixed(0)}',
                                style: TextStyle(fontSize: 13, color: Colors.grey.shade700, decoration: TextDecoration.lineThrough),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 8),
                        if (widget.product.isPrime)
                          const Row(
                            children: [
                              Icon(Icons.check, color: Color(0xFFFFA41C), size: 18),
                              SizedBox(width: 2),
                              Text('prime', style: TextStyle(color: Color(0xFF1A98FF), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 15)),
                              SizedBox(width: 8),
                              Text('FREE delivery', style: TextStyle(fontSize: 13)),
                            ],
                          ),
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 13, color: Colors.black87),
                            children: [
                              const TextSpan(text: 'FREE delivery '),
                              TextSpan(text: _getDeliveryDate(), style: const TextStyle(fontWeight: FontWeight.bold)),
                              const TextSpan(text: '. Order within '),
                              const TextSpan(text: '8 hrs 42 mins', style: TextStyle(color: Color(0xFF067D62), fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('In Stock', style: TextStyle(color: Color(0xFF067D62), fontSize: 14, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Offers Section
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Available offers', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        _offerRow('Bank Offer', '10% instant discount on SBI Credit Cards'),
                        _offerRow('No Cost EMI', 'EMI starting from ₹${(widget.product.price / 6).toStringAsFixed(0)}/month'),
                        _offerRow('Partner Offer', 'Buy 2, get 5% extra discount'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Quantity + Buttons
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        // Quantity
                        Row(
                          children: [
                            const Text('Qty: ', style: TextStyle(fontWeight: FontWeight.w500)),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade400),
                                borderRadius: BorderRadius.circular(8),
                                color: const Color(0xFFF7F8F8),
                                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (_quantity > 1) setState(() => _quantity--);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        border: Border(right: BorderSide(color: Colors.grey.shade400)),
                                      ),
                                      child: const Icon(Icons.remove, size: 18),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text('$_quantity', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  ),
                                  InkWell(
                                    onTap: () => setState(() => _quantity++),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        border: Border(left: BorderSide(color: Colors.grey.shade400)),
                                      ),
                                      child: const Icon(Icons.add, size: 18),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        // Add to Cart
                        SizedBox(
                          width: double.infinity,
                          height: 44,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF0C14B),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                              elevation: 0,
                            ),
                            onPressed: () {
                              final cart = Provider.of<CartProvider>(context, listen: false);
                              for (int i = 0; i < _quantity; i++) {
                                cart.addItem(widget.product);
                              }
                              ScaffoldMessenger.of(context).hideCurrentSnackBar();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Added $_quantity item(s) to Cart'),
                                  duration: const Duration(seconds: 1),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('Add to Cart', style: TextStyle(color: Colors.black87, fontSize: 15)),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Buy Now
                        SizedBox(
                          width: double.infinity,
                          height: 44,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFA41C),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                              side: BorderSide.none,
                              elevation: 0,
                            ),
                            onPressed: () {
                              final cart = Provider.of<CartProvider>(context, listen: false);
                              for (int i = 0; i < _quantity; i++) {
                                cart.addItem(widget.product);
                              }
                              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
                            },
                            child: const Text('Buy Now', style: TextStyle(color: Colors.black87, fontSize: 15)),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Add to Wishlist
                        Consumer<WishlistProvider>(
                          builder: (context, wishlist, child) {
                            final isFav = wishlist.isFavorite(widget.product.id);
                            return SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                                  side: BorderSide(color: isFav ? Colors.red.shade300 : Colors.grey.shade400),
                                ),
                                onPressed: () {
                                  wishlist.toggleFavorite(widget.product);
                                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                                      duration: const Duration(seconds: 1),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                icon: Icon(
                                  isFav ? Icons.favorite : Icons.favorite_border,
                                  color: isFav ? Colors.red : Colors.grey.shade700,
                                  size: 20,
                                ),
                                label: Text(
                                  isFav ? 'Remove from Wishlist' : 'Add to Wishlist',
                                  style: TextStyle(color: isFav ? Colors.red.shade700 : Colors.black87, fontSize: 14),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Product Features
                  if (widget.product.features.isNotEmpty)
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('About this item', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          ...widget.product.features.map((f) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('•  ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F1111))),
                                Expanded(child: Text(f, style: const TextStyle(fontSize: 14, height: 1.4, color: Color(0xFF0F1111)))),
                              ],
                            ),
                          )),
                          const SizedBox(height: 6),
                          Text('• ${widget.product.description}', style: const TextStyle(fontSize: 14, height: 1.4, color: Color(0xFF565959))),
                        ],
                      ),
                    ),
                  const SizedBox(height: 2),

                  // Customer Reviews Summary
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Customer reviews', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            ...List.generate(5, (i) {
                              if (i < widget.product.rating.floor()) {
                                return const Icon(Icons.star, color: Color(0xFFFFA41C), size: 22);
                              } else if (i == widget.product.rating.floor() && widget.product.rating % 1 > 0) {
                                return const Icon(Icons.star_half, color: Color(0xFFFFA41C), size: 22);
                              }
                              return const Icon(Icons.star_border, color: Color(0xFFFFA41C), size: 22);
                            }),
                            const SizedBox(width: 8),
                            Text(
                              '${widget.product.rating} out of 5',
                              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatReviewCount(widget.product.reviewCount),
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                        const SizedBox(height: 14),
                        _ratingBar('5 star', 0.70),
                        _ratingBar('4 star', 0.18),
                        _ratingBar('3 star', 0.07),
                        _ratingBar('2 star', 0.03),
                        _ratingBar('1 star', 0.02),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // User Reviews Section
                  Consumer<ReviewsProvider>(
                    builder: (ctx, reviewsProvider, _) {
                      final userReviews = reviewsProvider.getReviewsForProduct(widget.product.id);
                      return Container(
                        color: Colors.white,
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Customer Reviews (${userReviews.length})',
                                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(builder: (_) => const WriteReviewScreen()),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF0C14B),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Text('Write a Review',
                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
                                  ),
                                ),
                              ],
                            ),
                            if (userReviews.isEmpty) ...[
                              const SizedBox(height: 16),
                              Center(
                                child: Column(
                                  children: [
                                    Icon(Icons.rate_review_outlined, size: 40, color: Colors.grey.shade300),
                                    const SizedBox(height: 8),
                                    Text('No reviews yet. Be the first!',
                                        style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                            ] else ...[
                              const SizedBox(height: 14),
                              ...userReviews.map((review) => _buildReviewCard(review)),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 2),

                  // Related products
                  if (related.isNotEmpty) ...[
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
                      child: const Text('Customers who bought this also bought', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                    Container(
                      color: Colors.white,
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: related.length,
                        itemBuilder: (ctx, i) => GestureDetector(
                          onTap: () => Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: related[i])),
                          ),
                          child: Container(
                            width: 140,
                            margin: const EdgeInsets.only(right: 10, bottom: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Container(
                                          color: Colors.white,
                                          width: 140,
                                          padding: const EdgeInsets.all(6),
                                          child: Image.network(related[i].imageUrl, fit: BoxFit.contain, width: 140,
                                              errorBuilder: (ctx, e, s) => const Center(child: Icon(Icons.image))),
                                        ),
                                      ),
                                      Positioned(
                                        top: 4,
                                        right: 4,
                                        child: Consumer<WishlistProvider>(
                                          builder: (context, wishlist, child) {
                                            final isFav = wishlist.isFavorite(related[i].id);
                                            return GestureDetector(
                                              onTap: () {
                                                wishlist.toggleFavorite(related[i]);
                                                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                                                    duration: const Duration(seconds: 1),
                                                    behavior: SnackBarBehavior.floating,
                                                  ),
                                                );
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withAlpha(220),
                                                  shape: BoxShape.circle,
                                                  boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 3)],
                                                ),
                                                child: Icon(
                                                  isFav ? Icons.favorite : Icons.favorite_border,
                                                  color: isFav ? Colors.red : Colors.grey.shade600,
                                                  size: 14,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(related[i].title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
                                Row(
                                  children: [
                                    const Text('₹', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                    Text(related[i].price.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _offerRow(String tag, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFCC0C39),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(description, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  Widget _ratingBar(String label, double percent) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(width: 45, child: Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF007185)))),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percent,
                backgroundColor: const Color(0xFFE7E7E7),
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFA41C)),
                minHeight: 16,
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(width: 35, child: Text('${(percent * 100).toInt()}%', style: const TextStyle(fontSize: 12, color: Color(0xFF007185)))),
        ],
      ),
    );
  }

  String _getDeliveryDate() {
    final now = DateTime.now();
    final delivery = now.add(const Duration(days: 2));
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return '${days[delivery.weekday - 1]}, ${months[delivery.month - 1]} ${delivery.day}';
  }

  String _formatReviewDate(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${dt.day} ${months[dt.month - 1]}, ${dt.year}';
  }

  Color _reviewRatingColor(int rating) {
    if (rating >= 4) return const Color(0xFF067D62);
    if (rating >= 3) return const Color(0xFFFF9900);
    return const Color(0xFFCC0C39);
  }

  Widget _buildReviewCard(dynamic review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info row
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF007185).withAlpha(20),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    review.userName.isNotEmpty ? review.userName[0].toUpperCase() : 'U',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF007185),
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    Text(_formatReviewDate(review.dateTime),
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _reviewRatingColor(review.rating).withAlpha(15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded, size: 14, color: _reviewRatingColor(review.rating)),
                    const SizedBox(width: 3),
                    Text(
                      '${review.rating}.0',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _reviewRatingColor(review.rating),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Stars row
          Row(
            children: List.generate(5, (i) => Icon(
              i < review.rating ? Icons.star_rounded : Icons.star_outline_rounded,
              size: 16,
              color: i < review.rating ? const Color(0xFFFFA41C) : Colors.grey.shade400,
            )),
          ),

          // Title
          if (review.title.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(review.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],

          // Body
          const SizedBox(height: 6),
          Text(review.body,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4)),

          // Pros
          if (review.pros.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.thumb_up_alt_rounded, size: 14, color: Color(0xFF067D62)),
                const SizedBox(width: 6),
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: (review.pros as List<String>).map((pro) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF067D62).withAlpha(15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(pro,
                          style: const TextStyle(fontSize: 11, color: Color(0xFF067D62))),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ],

          // Cons
          if (review.cons.isNotEmpty) ...[
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.thumb_down_alt_rounded, size: 14, color: Color(0xFFCC0C39)),
                const SizedBox(width: 6),
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: (review.cons as List<String>).map((con) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCC0C39).withAlpha(15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(con,
                          style: const TextStyle(fontSize: 11, color: Color(0xFFCC0C39))),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ],

          // Helpful buttons
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Was this review helpful?',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thanks for your feedback!'),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('👍 Yes', style: TextStyle(fontSize: 11)),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thanks for your feedback!'),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('👎 No', style: TextStyle(fontSize: 11)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

