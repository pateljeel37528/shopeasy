import 'package:flutter/material.dart';

class ShopEasyPrimeScreen extends StatefulWidget {
  const ShopEasyPrimeScreen({super.key});

  @override
  State<ShopEasyPrimeScreen> createState() => _ShopEasyPrimeScreenState();
}

class _ShopEasyPrimeScreenState extends State<ShopEasyPrimeScreen> {
  bool _isPrimeMember = false;
  int _selectedPlan = 1; // 0=monthly, 1=annual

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
          title: const Text('ShopEasy Prime',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: ListView(
        children: [
          // Hero Banner
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF232F3E), Color(0xFF37475A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00A8E1), Color(0xFF007185)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.workspace_premium, color: Colors.white, size: 22),
                      SizedBox(width: 6),
                      Text('PRIME',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _isPrimeMember
                      ? 'You are a Prime Member!'
                      : 'Unlock Exclusive Benefits',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isPrimeMember
                      ? 'Enjoy unlimited free delivery and more'
                      : 'Free delivery, exclusive deals & more',
                  style: TextStyle(
                    color: Colors.white.withAlpha(200),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Benefits
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Prime Benefits',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _benefitTile(
                  Icons.local_shipping,
                  'Free & Fast Delivery',
                  'Unlimited free delivery on millions of items. Same-day & one-day delivery on eligible orders.',
                  const Color(0xFF00A8E1),
                ),
                _benefitTile(
                  Icons.movie_outlined,
                  'Prime Video',
                  'Watch exclusive movies, TV shows, and originals at no extra cost.',
                  const Color(0xFFFF9900),
                ),
                _benefitTile(
                  Icons.music_note,
                  'Prime Music',
                  'Ad-free streaming of over 100 million songs and podcasts.',
                  const Color(0xFF1DB954),
                ),
                _benefitTile(
                  Icons.menu_book,
                  'Prime Reading',
                  'Access a rotating selection of thousands of eBooks and magazines.',
                  const Color(0xFF8B5CF6),
                ),
                _benefitTile(
                  Icons.local_offer,
                  'Exclusive Deals',
                  'Early access to Lightning Deals, Prime Day offers, and member-only discounts.',
                  const Color(0xFFEF4444),
                ),
                _benefitTile(
                  Icons.photo_library_outlined,
                  'Prime Photos',
                  'Unlimited full-resolution photo storage with 5GB video storage.',
                  const Color(0xFF06B6D4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Pricing Plans
          if (!_isPrimeMember) ...[
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Choose Your Plan',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  // Monthly
                  GestureDetector(
                    onTap: () => setState(() => _selectedPlan = 0),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedPlan == 0
                              ? const Color(0xFF007185)
                              : Colors.grey.shade300,
                          width: _selectedPlan == 0 ? 2 : 1,
                        ),
                        color: _selectedPlan == 0
                            ? const Color(0xFF007185).withAlpha(8)
                            : Colors.white,
                      ),
                      child: Row(
                        children: [
                          Radio<int>(
                            value: 0,
                            groupValue: _selectedPlan,
                            onChanged: (v) => setState(() => _selectedPlan = v!),
                            activeColor: const Color(0xFF007185),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Monthly',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                                Text('Cancel anytime',
                                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('₹299',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF007185),
                                  )),
                              Text('/month', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Annual
                  GestureDetector(
                    onTap: () => setState(() => _selectedPlan = 1),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedPlan == 1
                              ? const Color(0xFF007185)
                              : Colors.grey.shade300,
                          width: _selectedPlan == 1 ? 2 : 1,
                        ),
                        color: _selectedPlan == 1
                            ? const Color(0xFF007185).withAlpha(8)
                            : Colors.white,
                      ),
                      child: Row(
                        children: [
                          Radio<int>(
                            value: 1,
                            groupValue: _selectedPlan,
                            onChanged: (v) => setState(() => _selectedPlan = v!),
                            activeColor: const Color(0xFF007185),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Annual',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFCC0C39).withAlpha(20),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      child: const Text('Save 50%',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFFCC0C39),
                                          )),
                                    ),
                                    const SizedBox(width: 6),
                                    const Text('Best Value',
                                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('₹1,499',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF007185),
                                  )),
                              Text('/year', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF0C14B),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 0,
                      ),
                      onPressed: () {
                        setState(() => _isPrimeMember = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('🎉 Welcome to ShopEasy Prime!'),
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: const Text('Start 30-Day Free Trial',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          )),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      _selectedPlan == 0
                          ? '₹299/month after trial. Cancel anytime.'
                          : '₹1,499/year after trial. Cancel anytime.',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            // Member Status
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF067D62).withAlpha(15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF067D62).withAlpha(40)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Color(0xFF067D62), size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Active Membership',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text('Renews on April 11, 2027',
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _statCard('Orders', '24', Icons.local_shipping),
                      const SizedBox(width: 10),
                      _statCard('Saved', '₹3,847', Icons.savings),
                      const SizedBox(width: 10),
                      _statCard('Watched', '16h', Icons.movie),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _benefitTile(IconData icon, String title, String desc, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withAlpha(20),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 3),
                Text(desc, style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, size: 22, color: const Color(0xFF007185)),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }
}
