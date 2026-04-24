import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final List<Map<String, dynamic>> _cards = [
    {
      'type': 'visa',
      'last4': '4521',
      'name': 'Jeel Patel',
      'expiry': '12/28',
      'isDefault': true,
      'color1': const Color(0xFF1A1F71),
      'color2': const Color(0xFF2D3494),
    },
    {
      'type': 'mastercard',
      'last4': '8734',
      'name': 'Jeel Patel',
      'expiry': '06/27',
      'isDefault': false,
      'color1': const Color(0xFF0D0D0D),
      'color2': const Color(0xFF434343),
    },
  ];

  final List<Map<String, dynamic>> _upiAccounts = [
    {'id': 'jeel@okicici', 'bank': 'ICICI Bank', 'isPrimary': true},
    {'id': 'jeel@oksbi', 'bank': 'SBI', 'isPrimary': false},
  ];

  bool _showCardNumber = false;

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
          title: const Text('Payment Methods',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: ListView(
        children: [
          // Wallet Balance
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF007185), Color(0xFF00A8B5)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.account_balance_wallet, color: Colors.white, size: 26),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ShopEasy Pay Balance',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                    const SizedBox(height: 2),
                    const Text('₹2,450.00',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF007185))),
                  ],
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Add money feature coming soon!'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: const Text('+ Add Money',
                      style: TextStyle(color: Color(0xFF007185), fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Credit/Debit Cards
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Cards', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Add card feature coming soon!'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: const Text('+ Add Card',
                      style: TextStyle(color: Color(0xFF007185), fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _cards.length,
              itemBuilder: (ctx, i) {
                final card = _cards[i];
                return Container(
                  width: 280,
                  margin: const EdgeInsets.only(right: 14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [card['color1'] as Color, card['color2'] as Color],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: (card['color1'] as Color).withAlpha(100),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            card['type'] == 'visa' ? 'VISA' : 'MasterCard',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          if (card['isDefault'] as bool)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(40),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text('Default',
                                  style: TextStyle(color: Colors.white, fontSize: 10)),
                            ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => setState(() => _showCardNumber = !_showCardNumber),
                        child: Text(
                          _showCardNumber
                              ? '4521  ****  ****  ${card['last4']}'
                              : '****  ****  ****  ${card['last4']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('CARD HOLDER',
                                  style: TextStyle(color: Colors.white.withAlpha(150), fontSize: 9)),
                              Text(card['name'] as String,
                                  style: const TextStyle(color: Colors.white, fontSize: 13)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('EXPIRES',
                                  style: TextStyle(color: Colors.white.withAlpha(150), fontSize: 9)),
                              Text(card['expiry'] as String,
                                  style: const TextStyle(color: Colors.white, fontSize: 13)),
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
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 12),
          ),
          const SizedBox(height: 2),

          // UPI Accounts
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('UPI Accounts', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Link UPI feature coming soon!'),
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Text('+ Link UPI',
                          style: TextStyle(color: Color(0xFF007185), fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...List.generate(_upiAccounts.length, (i) {
                  final upi = _upiAccounts[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: upi['isPrimary'] as bool
                            ? const Color(0xFF007185).withAlpha(60)
                            : Colors.grey.shade200,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF007185).withAlpha(20),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.account_balance, size: 20, color: Color(0xFF007185)),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(upi['id'] as String,
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            Text(upi['bank'] as String,
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                          ],
                        ),
                        const Spacer(),
                        if (upi['isPrimary'] as bool)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF067D62).withAlpha(20),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text('Primary',
                                style: TextStyle(
                                    fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF067D62))),
                          ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Net Banking
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Net Banking', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ...['HDFC Bank', 'ICICI Bank', 'SBI', 'Axis Bank'].map((bank) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.account_balance, size: 18, color: Colors.black54),
                      ),
                      title: Text(bank, style: const TextStyle(fontSize: 14)),
                      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
                      dense: true,
                      onTap: () {},
                    )),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Cash on Delivery
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF067D62).withAlpha(20),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.payments_outlined, size: 22, color: Color(0xFF067D62)),
                ),
                const SizedBox(width: 14),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cash on Delivery', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    Text('Available for eligible orders',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF067D62).withAlpha(20),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('Enabled',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF067D62))),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
