import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mock_data.dart';
import '../models/product.dart';
import '../models/review.dart';
import '../providers/reviews_provider.dart';
import '../providers/auth_provider.dart';

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  Product? _selectedProduct;
  int _rating = 0;
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _reviewCtrl = TextEditingController();
  bool _isSubmitted = false;

  // Pros/Cons
  final List<String> _selectedPros = [];
  final List<String> _selectedCons = [];

  final List<String> _prosOptions = [
    'Great quality',
    'Value for money',
    'Fast delivery',
    'Good packaging',
    'Matches description',
    'Durable',
    'Easy to use',
    'Stylish design',
  ];

  final List<String> _consOptions = [
    'Poor quality',
    'Overpriced',
    'Slow delivery',
    'Bad packaging',
    'Doesn\'t match description',
    'Fragile',
    'Complicated',
    'Looks different',
  ];

  String _getRatingLabel(int rating) {
    switch (rating) {
      case 1:
        return 'Poor';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Very Good';
      case 5:
        return 'Excellent';
      default:
        return 'Tap to rate';
    }
  }

  Color _getRatingColor(int rating) {
    switch (rating) {
      case 1:
        return const Color(0xFFCC0C39);
      case 2:
        return const Color(0xFFFF9900);
      case 3:
        return const Color(0xFFFF9900);
      case 4:
        return const Color(0xFF067D62);
      case 5:
        return const Color(0xFF067D62);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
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
          title: const Text('Write a Review',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: _isSubmitted ? _buildSubmitted() : (_selectedProduct == null ? _buildProductList() : _buildReviewForm()),
    );
  }

  // Product selection list
  Widget _buildProductList() {
    return ListView(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Select a Product to Review',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Share your experience to help other shoppers',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          color: Colors.white,
          child: Column(
            children: mockProducts.take(10).map((product) {
              return Column(
                children: [
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        product.imageUrl,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          width: 52,
                          height: 52,
                          color: Colors.grey.shade100,
                          child: const Icon(Icons.image),
                        ),
                      ),
                    ),
                    title: Text(product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13)),
                    subtitle: Row(
                      children: [
                        Text('₹${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 8),
                        Row(
                          children: List.generate(5, (i) => Icon(
                            i < product.rating.floor() ? Icons.star : Icons.star_border,
                            size: 12,
                            color: const Color(0xFFFF9900),
                          )),
                        ),
                      ],
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF007185).withAlpha(15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text('Review',
                          style: TextStyle(color: Color(0xFF007185), fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                    onTap: () => setState(() => _selectedProduct = product),
                  ),
                  Divider(height: 1, indent: 80, color: Colors.grey.shade200),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // Review form
  Widget _buildReviewForm() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              // Product header
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        _selectedProduct!.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey.shade100,
                          child: const Icon(Icons.image),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_selectedProduct!.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () => setState(() => _selectedProduct = null),
                            child: const Text('Change product',
                                style: TextStyle(color: Color(0xFF007185), fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Star rating
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text('Overall Rating',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (i) {
                        return GestureDetector(
                          onTap: () => setState(() => _rating = i + 1),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: AnimatedScale(
                              scale: i < _rating ? 1.15 : 1.0,
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                i < _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                                size: 44,
                                color: i < _rating
                                    ? _getRatingColor(_rating)
                                    : Colors.grey.shade400,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        _getRatingLabel(_rating),
                        key: ValueKey(_rating),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _getRatingColor(_rating),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Title
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Review Title',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _titleCtrl,
                      decoration: InputDecoration(
                        hintText: 'Summarize your experience in a line...',
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFF007185), width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Review body
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your Review',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _reviewCtrl,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: 'What did you like or dislike? How was the quality?',
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: const EdgeInsets.all(14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFF007185), width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Pros
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.thumb_up_alt_outlined, size: 18, color: Color(0xFF067D62)),
                        const SizedBox(width: 8),
                        const Text('Pros',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 6),
                        Text('(optional)', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _prosOptions.map((pro) {
                        final isSelected = _selectedPros.contains(pro);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedPros.remove(pro);
                              } else {
                                _selectedPros.add(pro);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF067D62).withAlpha(15)
                                  : Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF067D62)
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected)
                                  const Padding(
                                    padding: EdgeInsets.only(right: 4),
                                    child: Icon(Icons.check, size: 14, color: Color(0xFF067D62)),
                                  ),
                                Text(pro,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? const Color(0xFF067D62)
                                          : Colors.grey.shade700,
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                    )),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Cons
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.thumb_down_alt_outlined, size: 18, color: Color(0xFFCC0C39)),
                        const SizedBox(width: 8),
                        const Text('Cons',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 6),
                        Text('(optional)', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _consOptions.map((con) {
                        final isSelected = _selectedCons.contains(con);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedCons.remove(con);
                              } else {
                                _selectedCons.add(con);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFCC0C39).withAlpha(15)
                                  : Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFCC0C39)
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected)
                                  const Padding(
                                    padding: EdgeInsets.only(right: 4),
                                    child: Icon(Icons.check, size: 14, color: Color(0xFFCC0C39)),
                                  ),
                                Text(con,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? const Color(0xFFCC0C39)
                                          : Colors.grey.shade700,
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                    )),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),

              // Photo upload placeholder
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Photo upload coming soon!'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo_outlined, size: 24, color: Colors.grey.shade500),
                        const SizedBox(width: 10),
                        Text('Add Photos',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade600,
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Submit button
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: (_rating > 0 && _reviewCtrl.text.isNotEmpty)
                    ? const Color(0xFFF0C14B)
                    : Colors.grey.shade300,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              onPressed: (_rating > 0 && _reviewCtrl.text.isNotEmpty)
                  ? () {
                      final reviewsProvider = Provider.of<ReviewsProvider>(context, listen: false);
                      final authProvider = Provider.of<AuthProvider>(context, listen: false);
                      reviewsProvider.addReview(Review(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        productId: _selectedProduct!.id,
                        userName: authProvider.userName.isNotEmpty ? authProvider.userName : 'ShopEasy User',
                        rating: _rating,
                        title: _titleCtrl.text,
                        body: _reviewCtrl.text,
                        pros: List.from(_selectedPros),
                        cons: List.from(_selectedCons),
                        dateTime: DateTime.now(),
                      ));
                      setState(() => _isSubmitted = true);
                    }
                  : null,
              child: const Text('Submit Review',
                  style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
      ],
    );
  }

  // Submitted confirmation
  Widget _buildSubmitted() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF067D62).withAlpha(20),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.rate_review, size: 40, color: Color(0xFF067D62)),
              ),
              const SizedBox(height: 20),
              const Text('Thank You for Your Review!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(
                'Your review helps other shoppers make better decisions. It will be visible after a brief moderation check.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.4),
              ),
              const SizedBox(height: 24),
              // Review preview
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ...List.generate(5, (i) => Icon(
                          i < _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                          size: 18,
                          color: i < _rating ? _getRatingColor(_rating) : Colors.grey.shade400,
                        )),
                        const SizedBox(width: 8),
                        Text(_getRatingLabel(_rating),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _getRatingColor(_rating),
                            )),
                      ],
                    ),
                    if (_titleCtrl.text.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(_titleCtrl.text,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                    const SizedBox(height: 6),
                    Text(_reviewCtrl.text,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4)),
                    if (_selectedPros.isNotEmpty || _selectedCons.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      if (_selectedPros.isNotEmpty)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.thumb_up, size: 14, color: Color(0xFF067D62)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(_selectedPros.join(', '),
                                  style: const TextStyle(fontSize: 12, color: Color(0xFF067D62))),
                            ),
                          ],
                        ),
                      if (_selectedCons.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.thumb_down, size: 14, color: Color(0xFFCC0C39)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(_selectedCons.join(', '),
                                  style: const TextStyle(fontSize: 12, color: Color(0xFFCC0C39))),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF0C14B),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done',
                      style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
