import 'package:flutter/material.dart';

class ShopEasyPayScreen extends StatefulWidget {
  const ShopEasyPayScreen({super.key});

  @override
  State<ShopEasyPayScreen> createState() => _ShopEasyPayScreenState();
}

class _ShopEasyPayScreenState extends State<ShopEasyPayScreen> {
  double _balance = 1500.00;
  final TextEditingController _amountController = TextEditingController();

  void _addMoney() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Add Money to ShopEasy Pay', style: TextStyle(fontSize: 18)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Enter amount to add:', style: TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixText: '₹ ',
                hintText: '0.00',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF007185), width: 1.5),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _amountController.clear();
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF0C14B),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              double? amount = double.tryParse(_amountController.text);
              if (amount != null && amount > 0) {
                setState(() {
                  _balance += amount;
                });
                Navigator.of(ctx).pop();
                _amountController.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Added ₹${amount.toStringAsFixed(2)} to your balance.'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: const Text('Add Money', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  void _showFeature(String feature) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is currently unavailable.'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      appBar: AppBar(
        title: const Text('ShopEasy Pay'),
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
                  const Icon(Icons.account_balance_wallet, size: 60, color: Color(0xFF007185)),
                  const SizedBox(height: 16),
                  const Text('ShopEasy Pay Balance', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 8),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      '₹${_balance.toStringAsFixed(2)}',
                      key: ValueKey<double>(_balance),
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _addMoney,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD814),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 45),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('Add Money', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  _buildActionTile(Icons.send, 'Send Money', () => _showFeature('Send Money')),
                  _buildActionTile(Icons.qr_code_scanner, 'Scan & Pay', () => _showFeature('Scan & Pay')),
                  _buildActionTile(Icons.receipt_long, 'Pay Bills', () => _showFeature('Pay Bills')),
                  _buildActionTile(Icons.account_balance, 'Bank Transfer', () => _showFeature('Bank Transfer')),
                ],
              ),
            ),
            const SizedBox(height: 20),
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
