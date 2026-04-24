import 'package:flutter/material.dart';
import 'track_order_screen.dart';
import 'return_item_screen.dart';
import 'payment_issue_screen.dart';
import 'write_review_screen.dart';

class CustomerServiceScreen extends StatefulWidget {
  const CustomerServiceScreen({super.key});

  @override
  State<CustomerServiceScreen> createState() => _CustomerServiceScreenState();
}

class _CustomerServiceScreenState extends State<CustomerServiceScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final List<Map<String, dynamic>> _faqSections = [
    {
      'title': 'Orders & Shipping',
      'icon': Icons.local_shipping_outlined,
      'faqs': [
        {
          'q': 'Where is my order?',
          'a': 'Go to Your Orders to track your delivery. You\'ll see the estimated delivery date and real-time tracking once shipped.',
        },
        {
          'q': 'Can I change my delivery address?',
          'a': 'You can change the address before the item ships. Go to Your Orders > Order Details > Change Shipping Address.',
        },
        {
          'q': 'How do I track my package?',
          'a': 'Visit Your Orders and select the order. You\'ll find a tracking link that shows real-time location updates.',
        },
      ],
    },
    {
      'title': 'Returns & Refunds',
      'icon': Icons.assignment_return_outlined,
      'faqs': [
        {
          'q': 'How do I return an item?',
          'a': 'Go to Your Orders, select the item, and click "Return or Replace". Follow the steps to print a return label and schedule pickup.',
        },
        {
          'q': 'When will I get my refund?',
          'a': 'Refunds are processed within 5-7 business days after we receive the returned item. The amount is credited to your original payment method.',
        },
        {
          'q': 'What is the return policy?',
          'a': 'Most items can be returned within 30 days of delivery. Some categories like electronics have a 10-day return window.',
        },
      ],
    },
    {
      'title': 'Payments & Gift Cards',
      'icon': Icons.payment_outlined,
      'faqs': [
        {
          'q': 'Why was my payment declined?',
          'a': 'Check that your card details are correct and that you have sufficient funds. Contact your bank if the issue persists.',
        },
        {
          'q': 'How do I redeem a gift card?',
          'a': 'Go to Your Account > Gift Cards > Redeem a Gift Card. Enter the claim code from the back of the card.',
        },
      ],
    },
    {
      'title': 'Account & Security',
      'icon': Icons.security_outlined,
      'faqs': [
        {
          'q': 'How do I change my password?',
          'a': 'Go to Your Account > Login & Security > Change Password. You\'ll need to enter your current password first.',
        },
        {
          'q': 'How do I enable two-factor authentication?',
          'a': 'Go to Your Account > Login & Security > Two-Step Verification to set up SMS or authenticator app verification.',
        },
      ],
    },
  ];

  final Set<int> _expandedSections = {0};
  final Map<String, bool> _expandedFaqs = {};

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
          title: const Text('Customer Service',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: ListView(
        children: [
          // Search Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('How can we help?',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Search for help topics...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF007185)),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFF007185), width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Quick Actions
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Quick Actions',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _quickAction(Icons.inventory_2_outlined, 'Track\nOrder', const Color(0xFF007185), () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrackOrderScreen()));
                    }),
                    const SizedBox(width: 10),
                    _quickAction(Icons.assignment_return, 'Return\nItem', const Color(0xFFFF9900), () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReturnItemScreen()));
                    }),
                    const SizedBox(width: 10),
                    _quickAction(Icons.payment, 'Payment\nIssue', const Color(0xFFCC0C39), () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PaymentIssueScreen()));
                    }),
                    const SizedBox(width: 10),
                    _quickAction(Icons.rate_review_outlined, 'Write\nReview', const Color(0xFF067D62), () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WriteReviewScreen()));
                    }),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // FAQ Sections
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: const Text('Frequently Asked Questions',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
          ...List.generate(_faqSections.length, (sectionIndex) {
            final section = _faqSections[sectionIndex];
            final isExpanded = _expandedSections.contains(sectionIndex);
            return Container(
              color: Colors.white,
              child: Column(
                children: [
                  ListTile(
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF007185).withAlpha(15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(section['icon'] as IconData,
                          size: 18, color: const Color(0xFF007185)),
                    ),
                    title: Text(section['title'] as String,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    trailing: Icon(
                      isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      setState(() {
                        if (isExpanded) {
                          _expandedSections.remove(sectionIndex);
                        } else {
                          _expandedSections.add(sectionIndex);
                        }
                      });
                    },
                  ),
                  if (isExpanded)
                    ...(section['faqs'] as List<Map<String, String>>).map((faq) {
                      final key = '${sectionIndex}_${faq['q']}';
                      final faqExpanded = _expandedFaqs[key] ?? false;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _expandedFaqs[key] = !faqExpanded;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                                margin: const EdgeInsets.only(bottom: 4),
                                decoration: BoxDecoration(
                                  color: faqExpanded
                                      ? const Color(0xFF007185).withAlpha(8)
                                      : Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          faqExpanded
                                              ? Icons.remove_circle_outline
                                              : Icons.add_circle_outline,
                                          size: 18,
                                          color: const Color(0xFF007185),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(faq['q']!,
                                              style: const TextStyle(
                                                  fontSize: 13, fontWeight: FontWeight.w500)),
                                        ),
                                      ],
                                    ),
                                    if (faqExpanded) ...[
                                      const SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 28),
                                        child: Text(faq['a']!,
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Colors.grey.shade700,
                                              height: 1.4,
                                            )),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  if (isExpanded) const SizedBox(height: 8),
                  Divider(height: 1, color: Colors.grey.shade200),
                ],
              ),
            );
          }),
          const SizedBox(height: 2),

          // Contact Options
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Contact Us',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                _contactTile(
                  Icons.chat_bubble_outline,
                  'Live Chat',
                  'Chat with a support agent',
                  'Available 24/7',
                  const Color(0xFF007185),
                ),
                const SizedBox(height: 10),
                _contactTile(
                  Icons.phone_outlined,
                  'Call Us',
                  '+91 1800-XXX-XXXX',
                  'Mon-Sun, 6AM - 12AM',
                  const Color(0xFF067D62),
                ),
                const SizedBox(height: 10),
                _contactTile(
                  Icons.email_outlined,
                  'Email Support',
                  'support@shopeasy.com',
                  'Response within 24 hours',
                  const Color(0xFFFF9900),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Feedback
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(Icons.feedback_outlined, size: 36, color: Colors.grey.shade400),
                const SizedBox(height: 10),
                const Text('Was this helpful?',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _feedbackButton('👍 Yes', const Color(0xFF067D62)),
                    const SizedBox(width: 12),
                    _feedbackButton('👎 No', const Color(0xFFCC0C39)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: color.withAlpha(12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withAlpha(40)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactTile(IconData icon, String title, String subtitle, String badge, Color color) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title feature coming soon!'),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withAlpha(8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withAlpha(40)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withAlpha(25),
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
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withAlpha(20),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(badge,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _feedbackButton(String label, Color color) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color.withAlpha(100)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      ),
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thank you for your feedback!'),
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 1),
          ),
        );
      },
      child: Text(label, style: TextStyle(color: color, fontSize: 14)),
    );
  }
}
