import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';
import '../providers/cart_provider.dart';
import 'product_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _selectedFilter = 'Orders';
  String _searchQuery = '';

  String _padTime(int value) => value.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final ordersData = Provider.of<OrdersProvider>(context);
    var orders = ordersData.orders;

    // Filter by search
    if (_searchQuery.isNotEmpty) {
      orders = orders.where((order) =>
        order.products.any((item) =>
          item.product.title.toLowerCase().contains(_searchQuery.toLowerCase())
        )
      ).toList();
    }

    // Filter by chip
    if (_selectedFilter == 'Not Yet Shipped') {
      orders = []; // Demo: no pending orders
    } else if (_selectedFilter == 'Cancelled') {
      orders = []; // Demo: no cancelled orders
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
          title: const Text('Your Orders', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: const InputDecoration(
                  hintText: 'Search all orders',
                  hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.only(bottom: 8),
                  filled: false,
                ),
              ),
            ),
          ),
          // Filter tabs
          Container(
            color: Colors.white,
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _filterChip('Orders'),
                _filterChip('Buy Again'),
                _filterChip('Not Yet Shipped'),
                _filterChip('Cancelled'),
              ],
            ),
          ),
          const Divider(height: 1),

          // Orders list
          Expanded(
            child: orders.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _selectedFilter == 'Cancelled'
                              ? Icons.cancel_outlined
                              : _selectedFilter == 'Not Yet Shipped'
                                  ? Icons.local_shipping_outlined
                                  : Icons.receipt_long_outlined,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _selectedFilter == 'Orders' && _searchQuery.isNotEmpty
                              ? 'No matching orders'
                              : _selectedFilter == 'Cancelled'
                                  ? 'No cancelled orders'
                                  : _selectedFilter == 'Not Yet Shipped'
                                      ? 'No pending shipments'
                                      : 'No orders yet',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _selectedFilter == 'Orders' && _searchQuery.isEmpty
                              ? 'Looks like you haven\'t placed any orders.\nStart shopping to see your orders here.'
                              : _searchQuery.isNotEmpty
                                  ? 'Try a different search term.'
                                  : 'All your orders are up to date!',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4),
                        ),
                      ],
                    ),
                  )
                : _selectedFilter == 'Buy Again'
                    ? _buildBuyAgainView(ordersData)
                    : ListView.separated(
                        padding: const EdgeInsets.only(top: 2),
                        itemCount: orders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 2),
                        itemBuilder: (ctx, i) {
                          final order = orders[i];
                          final d = order.dateTime;
                          final dateString = '${_padTime(d.day)}/${_padTime(d.month)}/${d.year}';

                          return Container(
                            color: Colors.white,
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Order header
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8F5E9),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'Delivered',
                                        style: TextStyle(color: Color(0xFF067D62), fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    Text(dateString, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                // Order items - tappable to go to product details
                                ...order.products.map((item) => GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (_) => ProductDetailsScreen(product: item.product),
                                    ));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(6),
                                            border: Border.all(color: Colors.grey.shade200),
                                          ),
                                          padding: const EdgeInsets.all(4),
                                          child: Image.network(
                                            item.product.imageUrl,
                                            fit: BoxFit.contain,
                                            errorBuilder: (c, e, s) => const Icon(Icons.image, size: 30),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.product.title,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(fontSize: 13, color: Color(0xFF007185)),
                                              ),
                                              Text(
                                                'Qty: ${item.quantity}  •  ₹${item.product.price.toStringAsFixed(0)}',
                                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                                      ],
                                    ),
                                  ),
                                )),
                                const Divider(),
                                // Order footer
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total: ₹${order.amount.toStringAsFixed(0)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                    ),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            _showTrackingDialog(context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.grey.shade300),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: const Text(
                                              'Track Package',
                                              style: TextStyle(color: Color(0xFF007185), fontSize: 12),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          onTap: () {
                                            _showReviewDialog(context, order.products.first.product.title);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.grey.shade300),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: const Text(
                                              'Write Review',
                                              style: TextStyle(color: Color(0xFF007185), fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  // Buy Again - shows products from past orders with Add to Cart
  Widget _buildBuyAgainView(OrdersProvider ordersData) {
    final allProducts = ordersData.orders
        .expand((order) => order.products)
        .map((item) => item.product)
        .toSet()
        .toList();

    if (allProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.refresh, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text('Nothing to buy again', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.only(top: 2),
      itemCount: allProducts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 2),
      itemBuilder: (ctx, i) {
        final product = allProducts[i];
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
                ),
                child: Container(
                  width: 80,
                  height: 80,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Image.network(product.imageUrl, fit: BoxFit.contain,
                      errorBuilder: (c, e, s) => const Icon(Icons.image, size: 30)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
                      ),
                      child: Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, color: Color(0xFF0F1111))),
                    ),
                    const SizedBox(height: 4),
                    Text('₹${product.price.toStringAsFixed(0)}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () {
                          Provider.of<CartProvider>(context, listen: false).addItem(product);
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Added to Cart'),
                              duration: Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0C14B),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: const Text('Add to Cart', style: TextStyle(color: Colors.black87, fontSize: 12)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _filterChip(String label) {
    final selected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        child: Chip(
          label: Text(label, style: TextStyle(fontSize: 12, color: selected ? Colors.white : Colors.black87)),
          backgroundColor: selected ? const Color(0xFF232F3E) : Colors.grey.shade100,
          side: BorderSide(color: selected ? const Color(0xFF232F3E) : Colors.grey.shade300),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }

  void _showTrackingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Package Tracking', style: TextStyle(fontSize: 18)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _trackingStep('Order Placed', 'Your order has been confirmed', true),
            _trackingStep('Shipped', 'Package picked up by courier', true),
            _trackingStep('Out for Delivery', 'Package is on its way', true),
            _trackingStep('Delivered', 'Package delivered successfully', true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close', style: TextStyle(color: Color(0xFF007185))),
          ),
        ],
      ),
    );
  }

  Widget _trackingStep(String title, String subtitle, bool completed) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                completed ? Icons.check_circle : Icons.radio_button_unchecked,
                color: completed ? const Color(0xFF067D62) : Colors.grey,
                size: 20,
              ),
              Container(width: 2, height: 20, color: completed ? const Color(0xFF067D62) : Colors.grey.shade300),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: completed ? const Color(0xFF067D62) : Colors.grey,
                )),
                Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showReviewDialog(BuildContext context, String productTitle) {
    double rating = 5;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Write a Review', style: TextStyle(fontSize: 18)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(productTitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
              const SizedBox(height: 14),
              const Text('Overall Rating', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Row(
                children: List.generate(5, (i) => GestureDetector(
                  onTap: () => setDialogState(() => rating = i + 1.0),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Icon(
                      i < rating ? Icons.star : Icons.star_border,
                      color: const Color(0xFFFFA41C),
                      size: 32,
                    ),
                  ),
                )),
              ),
              const SizedBox(height: 14),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Share your experience...',
                  hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Thank you for your review! ⭐'),
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF0C14B),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('Submit', style: TextStyle(color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}
