import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/cart_provider.dart';
import '../../providers/orders_provider.dart';
import 'order_success_screen.dart';

class CheckoutPaymentScreen extends StatefulWidget {
  const CheckoutPaymentScreen({super.key});

  @override
  State<CheckoutPaymentScreen> createState() => _CheckoutPaymentScreenState();
}

class _CheckoutPaymentScreenState extends State<CheckoutPaymentScreen> {
  int _selectedPayment = 0;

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
          title: const Text('Payment Method'),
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
                _stepLine(true),
                _stepIndicator('Payment', 2, true),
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
                  // Payment Methods
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Select a payment method', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 14),
                        _paymentOption(0, 'Credit / Debit Card', Icons.credit_card, 'Visa, Mastercard, Amex'),
                        _paymentOption(1, 'Net Banking', Icons.account_balance, 'All major banks'),
                        _paymentOption(2, 'UPI', Icons.phone_android, 'Google Pay, PhonePe, Paytm'),
                        _paymentOption(3, 'Cash on Delivery', Icons.money, 'Pay when delivered'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Card details (if card selected)
                  if (_selectedPayment == 0)
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(14),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Card Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 14),
                          TextField(decoration: InputDecoration(labelText: 'Card Number', prefixIcon: Icon(Icons.credit_card, size: 20))),
                          SizedBox(height: 12),
                          TextField(decoration: InputDecoration(labelText: 'Name on Card')),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(child: TextField(decoration: InputDecoration(labelText: 'MM/YY'))),
                              SizedBox(width: 12),
                              Expanded(child: TextField(decoration: InputDecoration(labelText: 'CVV'), obscureText: true)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 2),

                  // Promo code
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Gift cards & promo codes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Enter code',
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 44,
                              child: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Promo code applied!'), duration: Duration(seconds: 1), behavior: SnackBarBehavior.floating),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF7F8F8),
                                  side: BorderSide(color: Colors.grey.shade400),
                                  elevation: 0,
                                ),
                                child: const Text('Apply', style: TextStyle(color: Colors.black87)),
                              ),
                            ),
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
                        _summaryRow('Items (${cart.totalItemCount}):', '₹${cart.totalAmount.toStringAsFixed(0)}'),
                        _summaryRow('Delivery:', 'FREE'),
                        _summaryRow('Promotion Applied:', '-₹0'),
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

          // Place order button
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    children: const [
                      TextSpan(text: 'By placing your order, you agree to ShopEasy\'s '),
                      TextSpan(text: 'privacy notice', style: TextStyle(color: Color(0xFF007185))),
                      TextSpan(text: ' and '),
                      TextSpan(text: 'conditions of use', style: TextStyle(color: Color(0xFF007185))),
                      TextSpan(text: '.'),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      Provider.of<OrdersProvider>(context, listen: false).addOrder(
                        cart.items.values.toList(),
                        cart.totalAmount,
                      );
                      cart.clear();
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const OrderSuccessScreen()),
                        (route) => route.isFirst,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF0C14B),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Place your order', style: TextStyle(color: Colors.black87, fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption(int index, String title, IconData icon, String subtitle) {
    final selected = _selectedPayment == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: selected ? const Color(0xFFFFA41C) : Colors.grey.shade300, width: selected ? 2 : 1),
          borderRadius: BorderRadius.circular(8),
          color: selected ? const Color(0xFFFFF8E1) : Colors.white,
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: selected ? const Color(0xFFFFA41C) : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Icon(icon, size: 24, color: Colors.grey.shade700),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
          ],
        ),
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
              child: Text('$step', style: TextStyle(color: active ? Colors.white : Colors.grey.shade600, fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: active ? FontWeight.bold : FontWeight.normal, color: active ? const Color(0xFFFFA41C) : Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _stepLine(bool active) {
    return Expanded(child: Container(height: 2, margin: const EdgeInsets.only(bottom: 16), color: active ? const Color(0xFFFFA41C) : Colors.grey.shade300));
  }

  Widget _summaryRow(String label, String value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: bold ? 16 : 14, fontWeight: bold ? FontWeight.bold : FontWeight.normal, color: color)),
        ],
      ),
    );
  }
}
