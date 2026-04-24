import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';
import '../models/order.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key});

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {
  final TextEditingController _orderIdCtrl = TextEditingController();
  Order? _selectedOrder;
  int _currentStep = -1;

  final List<Map<String, dynamic>> _trackingSteps = [
    {'title': 'Order Placed', 'subtitle': 'Your order has been confirmed', 'icon': Icons.shopping_cart_checkout},
    {'title': 'Processing', 'subtitle': 'Seller is preparing your order', 'icon': Icons.inventory_2},
    {'title': 'Shipped', 'subtitle': 'Your package is on its way', 'icon': Icons.local_shipping},
    {'title': 'Out for Delivery', 'subtitle': 'Arriving today by 9 PM', 'icon': Icons.delivery_dining},
    {'title': 'Delivered', 'subtitle': 'Package delivered successfully', 'icon': Icons.check_circle},
  ];

  void _simulateTracking(Order order) {
    setState(() {
      _selectedOrder = order;
      _currentStep = 0;
    });
    _animateSteps();
  }

  void _animateSteps() async {
    for (int i = 1; i <= 3; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        setState(() => _currentStep = i);
      }
    }
  }

  String _formatDate(DateTime dt) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${dt.day} ${months[dt.month - 1]}, ${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrdersProvider>(context).orders;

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
          title: const Text('Track Order',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: ListView(
        children: [
          // Search by Order ID
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Find Your Order',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Enter order ID or select from recent orders',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _orderIdCtrl,
                        decoration: InputDecoration(
                          hintText: 'Enter Order ID...',
                          prefixIcon: const Icon(Icons.search, size: 20, color: Color(0xFF007185)),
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
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0C14B),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 0,
                        ),
                        onPressed: () {
                          if (orders.isNotEmpty) {
                            _simulateTracking(orders.first);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('No orders found. Place an order first!'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                        child: const Text('Track', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Recent Orders to Track
          if (orders.isNotEmpty && _selectedOrder == null) ...[
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: const Text('Recent Orders',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
            Container(
              color: Colors.white,
              child: Column(
                children: orders.take(5).map((order) {
                  return Column(
                    children: [
                      ListTile(
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF007185).withAlpha(15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.local_shipping_outlined,
                              color: Color(0xFF007185), size: 22),
                        ),
                        title: Text(
                          '₹${order.amount.toStringAsFixed(0)} • ${order.products.length} item${order.products.length > 1 ? 's' : ''}',
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                        subtitle: Text(
                          'Ordered on ${_formatDate(order.dateTime)}',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF007185).withAlpha(15),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text('Track',
                              style: TextStyle(color: Color(0xFF007185), fontSize: 12, fontWeight: FontWeight.w600)),
                        ),
                        onTap: () => _simulateTracking(order),
                      ),
                      Divider(height: 1, indent: 72, color: Colors.grey.shade200),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],

          // No orders state
          if (orders.isEmpty && _selectedOrder == null)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  const Text('No Orders Yet',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Place an order to start tracking',
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                ],
              ),
            ),

          // Tracking Details
          if (_selectedOrder != null) ...[
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tracking Details',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () => setState(() {
                          _selectedOrder = null;
                          _currentStep = -1;
                        }),
                        child: const Text('Back to Orders',
                            style: TextStyle(color: Color(0xFF007185), fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF007185).withAlpha(10),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.receipt_long, size: 18, color: Color(0xFF007185)),
                        const SizedBox(width: 10),
                        Text(
                          '₹${_selectedOrder!.amount.toStringAsFixed(0)} • ${_selectedOrder!.products.length} item${_selectedOrder!.products.length > 1 ? 's' : ''}',
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                        const Spacer(),
                        Text(_formatDate(_selectedOrder!.dateTime),
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Items list
                  ...(_selectedOrder!.products.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                item.product.imageUrl,
                                width: 44,
                                height: 44,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) => Container(
                                  width: 44,
                                  height: 44,
                                  color: Colors.grey.shade100,
                                  child: const Icon(Icons.image, size: 20),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item.product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            Text('x${item.quantity}',
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                          ],
                        ),
                      ))),
                ],
              ),
            ),
            const SizedBox(height: 2),

            // Progress Timeline
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Shipment Progress',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      if (_currentStep >= 0 && _currentStep < 4)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF9900).withAlpha(20),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('In Transit',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFFF9900))),
                        ),
                      if (_currentStep >= 4)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF067D62).withAlpha(20),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('Delivered',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF067D62))),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(_trackingSteps.length, (i) {
                    final step = _trackingSteps[i];
                    final isCompleted = i <= _currentStep;
                    final isActive = i == _currentStep;
                    final color = isCompleted ? const Color(0xFF067D62) : Colors.grey.shade400;

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Timeline column
                        Column(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: isActive ? 36 : 28,
                              height: isActive ? 36 : 28,
                              decoration: BoxDecoration(
                                color: isCompleted ? color.withAlpha(20) : Colors.grey.shade100,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isCompleted ? color : Colors.grey.shade300,
                                  width: isActive ? 2.5 : 1.5,
                                ),
                              ),
                              child: Icon(
                                step['icon'] as IconData,
                                size: isActive ? 18 : 14,
                                color: color,
                              ),
                            ),
                            if (i < _trackingSteps.length - 1)
                              Container(
                                width: 2.5,
                                height: 36,
                                margin: const EdgeInsets.symmetric(vertical: 2),
                                color: i < _currentStep ? const Color(0xFF067D62) : Colors.grey.shade300,
                              ),
                          ],
                        ),
                        const SizedBox(width: 14),
                        // Content
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: isActive ? 4 : 2, bottom: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  step['title'] as String,
                                  style: TextStyle(
                                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                                    fontSize: isActive ? 15 : 14,
                                    color: isCompleted ? Colors.black87 : Colors.grey.shade500,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  step['subtitle'] as String,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isCompleted ? Colors.grey.shade700 : Colors.grey.shade400,
                                  ),
                                ),
                                if (isActive)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      _getTimeForStep(i),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF007185),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 2),

            // Delivery Info
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Delivery Information',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _deliveryInfoRow(Icons.location_on_outlined, 'Delivering to', 'Home - Ahmedabad, Gujarat 380015'),
                  const SizedBox(height: 10),
                  _deliveryInfoRow(Icons.local_shipping_outlined, 'Courier', 'ShopEasy Express'),
                  const SizedBox(height: 10),
                  _deliveryInfoRow(Icons.calendar_today_outlined, 'Expected by',
                      _formatDate(_selectedOrder!.dateTime.add(const Duration(days: 3)))),
                ],
              ),
            ),
          ],
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  String _getTimeForStep(int step) {
    final now = DateTime.now();
    switch (step) {
      case 0:
        return 'Today, ${now.hour}:${now.minute.toString().padLeft(2, '0')}';
      case 1:
        return 'Today, ${(now.hour + 1) % 24}:${now.minute.toString().padLeft(2, '0')}';
      case 2:
        return 'Tomorrow, 10:30 AM';
      case 3:
        return 'Arriving by 9:00 PM';
      default:
        return '';
    }
  }

  Widget _deliveryInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade600),
        const SizedBox(width: 10),
        Text('$label: ', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        Expanded(
          child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
