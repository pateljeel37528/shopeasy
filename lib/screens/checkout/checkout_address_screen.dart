import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import 'checkout_payment_screen.dart';

class CheckoutAddressScreen extends StatelessWidget {
  const CheckoutAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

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
          title: const Text('Shipping Address'),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            child: Row(
              children: [
                _stepIndicator('Address', 1, true),
                _stepLine(false),
                _stepIndicator('Payment', 2, false),
                _stepLine(false),
                _stepIndicator('Review', 3, false),
              ],
            ),
          ),
          const SizedBox(height: 2),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Saved address
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Select a delivery address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFFFA41C), width: 2),
                            borderRadius: BorderRadius.circular(8),
                            color: const Color(0xFFFFF8E1),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.radio_button_checked, color: Color(0xFFFFA41C), size: 20),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('John Doe', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                    const SizedBox(height: 2),
                                    Text('123 Main Street, Apt 4B\nNew York, NY 10001', style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.3)),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Edit your address in the form below'),
                                      duration: Duration(seconds: 1),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                child: const Text('Edit', style: TextStyle(color: Color(0xFF007185), fontSize: 13)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Add new address
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Or add a new address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 14),
                        const TextField(decoration: InputDecoration(labelText: 'Full Name')),
                        const SizedBox(height: 12),
                        const TextField(decoration: InputDecoration(labelText: 'Address Line 1')),
                        const SizedBox(height: 12),
                        const TextField(decoration: InputDecoration(labelText: 'Address Line 2 (optional)')),
                        const SizedBox(height: 12),
                        const Row(
                          children: [
                            Expanded(child: TextField(decoration: InputDecoration(labelText: 'City'))),
                            SizedBox(width: 12),
                            Expanded(child: TextField(decoration: InputDecoration(labelText: 'State'))),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          children: [
                            Expanded(child: TextField(decoration: InputDecoration(labelText: 'Zip Code'))),
                            SizedBox(width: 12),
                            Expanded(child: TextField(decoration: InputDecoration(labelText: 'Phone'))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Order summary
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Order Summary', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        _summaryRow('Items:', '₹${cart.totalAmount.toStringAsFixed(0)}'),
                        _summaryRow('Delivery:', 'FREE'),
                        const Divider(),
                        _summaryRow(
                          'Order Total:',
                          '₹${cart.totalAmount.toStringAsFixed(0)}',
                          bold: true,
                          color: const Color(0xFFB12704),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Continue button
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CheckoutPaymentScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0C14B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: const Text('Use this address', style: TextStyle(color: Colors.black87, fontSize: 15)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepIndicator(String label, int step, bool active) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? const Color(0xFFFFA41C) : Colors.grey.shade300,
            ),
            child: Center(
              child: Text(
                '$step',
                style: TextStyle(
                  color: active ? Colors.white : Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
              color: active ? const Color(0xFFFFA41C) : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepLine(bool active) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 16),
        color: active ? const Color(0xFFFFA41C) : Colors.grey.shade300,
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 16 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
