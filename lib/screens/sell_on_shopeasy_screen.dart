import 'package:flutter/material.dart';

class SellOnShopEasyScreen extends StatefulWidget {
  const SellOnShopEasyScreen({super.key});

  @override
  State<SellOnShopEasyScreen> createState() => _SellOnShopEasyScreenState();
}

class _SellOnShopEasyScreenState extends State<SellOnShopEasyScreen> {
  void _openSellerRegistration() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 24, right: 24, top: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Register as a Seller', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Create your seller account in just a few minutes.', style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'Store Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.store),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Business Email',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0C14B),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Registration submitted! We will contact you soon.'),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 3),
                    ),
                  );
                },
                child: const Text('Submit Application', style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        content: Text(content, style: const TextStyle(fontSize: 14, height: 1.4)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Got it!', style: TextStyle(color: Color(0xFF007185))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      appBar: AppBar(
        title: const Text('Sell on ShopEasy'),
        backgroundColor: const Color(0xFF84D8E3),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.storefront, size: 60, color: Color(0xFF007185)),
                  const SizedBox(height: 16),
                  const Text('Become a Seller', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    'Reach millions of customers. Start selling on ShopEasy today and grow your business.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _openSellerRegistration,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD814),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Register as a Seller', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  _buildActionTile(Icons.rocket_launch, 'Why sell on ShopEasy?', () {
                    _showInfoDialog(
                      'Why sell with us?',
                      'ShopEasy provides you with a massive audience, robust fulfillment network, and comprehensive seller tools to help you succeed.',
                    );
                  }),
                  _buildActionTile(Icons.monetization_on, 'Fees and Pricing', () {
                    _showInfoDialog(
                      'Fees and Pricing',
                      'We charge a flat 5% platform fee on all successful sales. No hidden charges or monthly subscripton fees.',
                    );
                  }),
                  _buildActionTile(Icons.support_agent, 'Seller Support', () {
                    _showInfoDialog(
                      'Seller Support',
                      'Our 24/7 dedicated seller support team is here to help you resolve any issues regarding your store or inventory.',
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile(IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: const Color(0xFF007185)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          onTap: onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }
}
