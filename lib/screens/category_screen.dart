import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../widgets/product_card.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryName;

  const CategoryScreen({super.key, required this.categoryName});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _sortBy = 'Featured';

  @override
  Widget build(BuildContext context) {
    var products = widget.categoryName == 'All'
        ? [...mockProducts]
        : mockProducts.where((p) => p.category.toLowerCase().contains(widget.categoryName.toLowerCase())).toList();

    // Sort
    if (_sortBy == 'Price: Low to High') {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'Price: High to Low') {
      products.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sortBy == 'Avg. Rating') {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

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
          title: Text(widget.categoryName, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        ),
      ),
      body: Column(
        children: [
          // Results count + Sort
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${products.length} result${products.length != 1 ? 's' : ''}',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
                GestureDetector(
                  onTap: () => _showSortSheet(context),
                  child: Row(
                    children: [
                      const Icon(Icons.sort, size: 18, color: Color(0xFF007185)),
                      const SizedBox(width: 4),
                      Text('Sort: $_sortBy', style: const TextStyle(color: Color(0xFF007185), fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Filter chips
          Container(
            color: Colors.white,
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              children: [
                _filterChip('Prime'),
                _filterChip('4★ & above'),
                _filterChip('Under ₹5000'),
                _filterChip('₹5000 - ₹10000'),
                _filterChip('₹10000+'),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Products grid
          Expanded(
            child: products.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 60, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No products in "${widget.categoryName}" yet',
                          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.58,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: products.length,
                    itemBuilder: (ctx, i) => ProductCard(product: products[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label, style: const TextStyle(fontSize: 12)),
        backgroundColor: Colors.grey.shade100,
        side: BorderSide(color: Colors.grey.shade300),
        padding: const EdgeInsets.symmetric(horizontal: 2),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  void _showSortSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Sort by', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _sortOption('Featured'),
            _sortOption('Price: Low to High'),
            _sortOption('Price: High to Low'),
            _sortOption('Avg. Rating'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _sortOption(String label) {
    return ListTile(
      title: Text(label, style: const TextStyle(fontSize: 14)),
      leading: Icon(
        _sortBy == label ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: _sortBy == label ? const Color(0xFFFFA41C) : Colors.grey,
      ),
      dense: true,
      onTap: () {
        setState(() => _sortBy = label);
        Navigator.of(context).pop();
      },
    );
  }
}
