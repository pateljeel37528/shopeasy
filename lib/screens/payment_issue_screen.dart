import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';
import '../models/order.dart';

class PaymentIssueScreen extends StatefulWidget {
  const PaymentIssueScreen({super.key});

  @override
  State<PaymentIssueScreen> createState() => _PaymentIssueScreenState();
}

class _PaymentIssueScreenState extends State<PaymentIssueScreen> {
  int _step = 0; // 0=type, 1=select order, 2=details, 3=submitted
  String? _issueType;
  Order? _selectedOrder;
  final TextEditingController _descCtrl = TextEditingController();
  String? _selectedUrgency;

  final List<Map<String, dynamic>> _issueTypes = [
    {
      'title': 'Payment Failed',
      'subtitle': 'Payment was deducted but order not placed',
      'icon': Icons.error_outline,
      'color': const Color(0xFFCC0C39),
    },
    {
      'title': 'Double Charged',
      'subtitle': 'Charged multiple times for the same order',
      'icon': Icons.replay,
      'color': const Color(0xFFFF9900),
    },
    {
      'title': 'Refund Not Received',
      'subtitle': 'Refund is pending beyond expected date',
      'icon': Icons.money_off,
      'color': const Color(0xFF007185),
    },
    {
      'title': 'Wrong Amount Charged',
      'subtitle': 'Charged a different amount than displayed',
      'icon': Icons.price_change_outlined,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'title': 'Promo Code Not Applied',
      'subtitle': 'Discount or coupon was not deducted',
      'icon': Icons.discount_outlined,
      'color': const Color(0xFF067D62),
    },
    {
      'title': 'EMI Issue',
      'subtitle': 'Problem with EMI conversion or charges',
      'icon': Icons.calendar_month_outlined,
      'color': const Color(0xFFEA580C),
    },
  ];

  String _formatDate(DateTime dt) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${dt.day} ${months[dt.month - 1]}, ${dt.year}';
  }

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
          title: const Text('Payment Issue',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: _step == 3 ? _buildSubmitted() : _buildContent(),
    );
  }

  Widget _buildContent() {
    switch (_step) {
      case 0:
        return _buildSelectIssueType();
      case 1:
        return _buildSelectOrder();
      case 2:
        return _buildDetails();
      default:
        return const SizedBox();
    }
  }

  // Step 0: Issue Type
  Widget _buildSelectIssueType() {
    return ListView(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('What\'s the issue?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Select the type of payment problem you\'re facing',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: _issueTypes.map((issue) {
              final isSelected = _issueType == issue['title'];
              return GestureDetector(
                onTap: () {
                  setState(() => _issueType = issue['title'] as String);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (issue['color'] as Color).withAlpha(10)
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? (issue['color'] as Color).withAlpha(100)
                          : Colors.grey.shade200,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: (issue['color'] as Color).withAlpha(20),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(issue['icon'] as IconData,
                            color: issue['color'] as Color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(issue['title'] as String,
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 2),
                            Text(issue['subtitle'] as String,
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                          ],
                        ),
                      ),
                      Icon(
                        isSelected ? Icons.check_circle : Icons.radio_button_off,
                        color: isSelected ? issue['color'] as Color : Colors.grey.shade400,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _issueType != null ? const Color(0xFFF0C14B) : Colors.grey.shade300,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              onPressed: _issueType != null ? () => setState(() => _step = 1) : null,
              child: const Text('Continue',
                  style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // Step 1: Select Order
  Widget _buildSelectOrder() {
    final orders = Provider.of<OrdersProvider>(context).orders;

    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Which order is affected?',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCC0C39).withAlpha(15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('Issue: $_issueType',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFCC0C39))),
                    ),
                  ],
                ),
              ),
              if (orders.isEmpty)
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    children: [
                      Icon(Icons.receipt_long_outlined, size: 48, color: Colors.grey.shade300),
                      const SizedBox(height: 12),
                      const Text('No orders found',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Text('You can still describe your issue in the next step',
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ...orders.map((order) {
                final isSelected = _selectedOrder?.id == order.id;
                return Container(
                  margin: const EdgeInsets.only(top: 2),
                  color: Colors.white,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF007185).withAlpha(20)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.receipt_outlined,
                          color: isSelected ? const Color(0xFF007185) : Colors.grey, size: 22),
                    ),
                    title: Text(
                      '₹${order.amount.toStringAsFixed(0)} • ${order.products.length} item${order.products.length > 1 ? 's' : ''}',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    subtitle: Text(_formatDate(order.dateTime),
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                    trailing: Icon(
                      isSelected ? Icons.check_circle : Icons.radio_button_off,
                      color: isSelected ? const Color(0xFF007185) : Colors.grey.shade400,
                    ),
                    onTap: () => setState(() => _selectedOrder = order),
                  ),
                );
              }),
            ],
          ),
        ),
        _navButtons(
          () => setState(() => _step = 0),
          'Continue',
          _selectedOrder != null || orders.isEmpty,
          () => setState(() => _step = 2),
        ),
      ],
    );
  }

  // Step 2: Details
  Widget _buildDetails() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Describe the issue',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Provide details so we can resolve this quickly',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Summary
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Summary',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.error_outline, size: 16, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text('Issue: ', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                        Text(_issueType ?? '',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    if (_selectedOrder != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.receipt_outlined, size: 16, color: Colors.grey.shade600),
                          const SizedBox(width: 8),
                          Text('Order: ', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                          Text(
                              '₹${_selectedOrder!.amount.toStringAsFixed(0)} on ${_formatDate(_selectedOrder!.dateTime)}',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Description
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Details *',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _descCtrl,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: 'E.g., I was charged ₹2,000 but the order shows ₹1,500...',
                        filled: true,
                        fillColor: Colors.grey.shade50,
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
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Urgency
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Priority Level',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _urgencyChip('Low', Colors.grey, _selectedUrgency == 'Low',
                            () => setState(() => _selectedUrgency = 'Low')),
                        const SizedBox(width: 8),
                        _urgencyChip('Medium', const Color(0xFFFF9900), _selectedUrgency == 'Medium',
                            () => setState(() => _selectedUrgency = 'Medium')),
                        const SizedBox(width: 8),
                        _urgencyChip('High', const Color(0xFFCC0C39), _selectedUrgency == 'High',
                            () => setState(() => _selectedUrgency = 'High')),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Attach screenshot hint
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Screenshot attachment coming soon!'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.attach_file, size: 20, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text('Attach a screenshot (optional)',
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        _navButtons(
          () => setState(() => _step = 1),
          'Submit Report',
          _descCtrl.text.isNotEmpty,
          () => setState(() => _step = 3),
        ),
      ],
    );
  }

  // Submitted
  Widget _buildSubmitted() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF067D62).withAlpha(20),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, size: 48, color: Color(0xFF067D62)),
              ),
              const SizedBox(height: 20),
              const Text('Report Submitted!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(
                'We\'ve received your payment issue report. Our team will investigate and get back to you within 24-48 hours.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.4),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _summaryRow('Ticket ID', 'PAY-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}'),
                    const SizedBox(height: 8),
                    _summaryRow('Issue', _issueType ?? ''),
                    const SizedBox(height: 8),
                    _summaryRow('Priority', _selectedUrgency ?? 'Medium'),
                    const SizedBox(height: 8),
                    _summaryRow('Expected Resolution', '24-48 hours'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF0C14B),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done',
                      style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _urgencyChip(String label, Color color, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? color.withAlpha(15) : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? color : Colors.grey.shade200,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: Text(label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? color : Colors.grey.shade600,
                )),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        Flexible(
          child: Text(value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }

  Widget _navButtons(VoidCallback onBack, String nextLabel, bool enabled, VoidCallback onNext) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                onPressed: onBack,
                child: const Text('Back', style: TextStyle(color: Colors.black87)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: enabled ? const Color(0xFFF0C14B) : Colors.grey.shade300,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                onPressed: enabled ? onNext : null,
                child: Text(nextLabel,
                    style: TextStyle(
                      color: enabled ? Colors.black87 : Colors.grey.shade500,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
