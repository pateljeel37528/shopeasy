import 'package:flutter/material.dart';

class GiftCardsScreen extends StatelessWidget {
  const GiftCardsScreen({super.key});

  void _showDialog(BuildContext context, String title, String body, String actionText) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        content: Text(body, style: const TextStyle(fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF0C14B),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$actionText processed!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(actionText, style: const TextStyle(color: Colors.black87)),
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
        title: const Text('Gift Cards'),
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
                  const Icon(Icons.card_giftcard, size: 60, color: Color(0xFF007185)),
                  const SizedBox(height: 16),
                  const Text('ShopEasy Gift Cards', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('The perfect gift for any occasion.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => _showDialog(context, 'Buy a Gift Card', 'Would you like to purchase a ₹500 ShopEasy Gift Card?', 'Purchase'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD814),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 45),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Buy a Gift Card', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  _buildActionTile(Icons.redeem, 'Redeem a Gift Card', () {
                    _showDialog(context, 'Redeem', 'Enter your 14-digit gift card code to redeem it to your balance.', 'Redeem');
                  }),
                  _buildActionTile(Icons.account_balance_wallet, 'View Gift Card Balance', () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Your Gift Card balance is ₹0.00'), behavior: SnackBarBehavior.floating),
                    );
                  }),
                  _buildActionTile(Icons.history, 'Gift Card History', () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('You have no previous gift card transactions.'), behavior: SnackBarBehavior.floating),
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
