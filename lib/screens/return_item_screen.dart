import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/orders_provider.dart';
import '../models/order.dart';

class ReturnItemScreen extends StatefulWidget {
  const ReturnItemScreen({super.key});

  @override
  State<ReturnItemScreen> createState() => _ReturnItemScreenState();
}

class _ReturnItemScreenState extends State<ReturnItemScreen> {
  int _step = 0; // 0=select order, 1=select items, 2=reason, 3=pickup, 4=confirmation
  Order? _selectedOrder;
  final Set<String> _selectedItems = {};
  String? _selectedReason;
  String? _selectedPickupSlot;
  final TextEditingController _commentCtrl = TextEditingController();

  final List<String> _returnReasons = [
    'Product is damaged or defective',
    'Wrong item received',
    'Item doesn\'t match description',
    'Size/fit issue',
    'Quality not as expected',
    'Changed my mind',
    'Better price available elsewhere',
    'Other',
  ];

  final List<Map<String, String>> _pickupSlots = [
    {'date': 'Tomorrow', 'time': '9:00 AM - 12:00 PM'},
    {'date': 'Tomorrow', 'time': '2:00 PM - 5:00 PM'},
    {'date': 'Day After', 'time': '9:00 AM - 12:00 PM'},
    {'date': 'Day After', 'time': '2:00 PM - 5:00 PM'},
  ];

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
          title: const Text('Return Item',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: List.generate(4, (i) {
                final labels = ['Select Order', 'Choose Items', 'Reason', 'Schedule'];
                final isActive = i <= _step;
                return Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive
                                    ? (i < _step ? const Color(0xFF067D62) : const Color(0xFFFF9900))
                                    : Colors.grey.shade200,
                              ),
                              child: Center(
                                child: i < _step
                                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                                    : Text('${i + 1}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: isActive ? Colors.white : Colors.grey,
                                        )),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(labels[i],
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                                  color: isActive ? Colors.black87 : Colors.grey,
                                )),
                          ],
                        ),
                      ),
                      if (i < 3)
                        Expanded(
                          child: Container(
                            height: 2,
                            margin: const EdgeInsets.only(bottom: 16),
                            color: i < _step ? const Color(0xFF067D62) : Colors.grey.shade200,
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 2),

          // Content
          Expanded(
            child: _step == 4 ? _buildConfirmation() : _buildStepContent(orders),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(List<Order> orders) {
    switch (_step) {
      case 0:
        return _buildSelectOrder(orders);
      case 1:
        return _buildSelectItems();
      case 2:
        return _buildSelectReason();
      case 3:
        return _buildSchedulePickup();
      default:
        return const SizedBox();
    }
  }

  // Step 0: Select Order
  Widget _buildSelectOrder(List<Order> orders) {
    if (orders.isEmpty) {
      return Container(
        color: Colors.white,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                const Text('No Orders Found',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Place an order first to initiate a return',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
              ],
            ),
          ),
        ),
      );
    }

    return ListView(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Select the order to return',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Only orders from the last 30 days are eligible',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
            ],
          ),
        ),
        ...orders.map((order) => Container(
              margin: const EdgeInsets.only(top: 2),
              color: Colors.white,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9900).withAlpha(15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.inventory_2_outlined, color: Color(0xFFFF9900), size: 24),
                ),
                title: Text(
                  '₹${order.amount.toStringAsFixed(0)} • ${order.products.length} item${order.products.length > 1 ? 's' : ''}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('Ordered ${_formatDate(order.dateTime)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {
                  setState(() {
                    _selectedOrder = order;
                    _step = 1;
                  });
                },
              ),
            )),
        const SizedBox(height: 30),
      ],
    );
  }

  // Step 1: Select Items
  Widget _buildSelectItems() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: const Text('Select items to return',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              ...(_selectedOrder?.products ?? []).map((item) {
                final isSelected = _selectedItems.contains(item.id);
                return Container(
                  margin: const EdgeInsets.only(top: 2),
                  color: Colors.white,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.product.imageUrl,
                        width: 52,
                        height: 52,
                        fit: BoxFit.contain,
                        errorBuilder: (c, e, s) => Container(
                          width: 52,
                          height: 52,
                          color: Colors.grey.shade100,
                          child: const Icon(Icons.image),
                        ),
                      ),
                    ),
                    title: Text(item.product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13)),
                    subtitle: Text('₹${item.product.price.toStringAsFixed(0)} × ${item.quantity}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    trailing: Checkbox(
                      value: isSelected,
                      onChanged: (v) {
                        setState(() {
                          if (v == true) {
                            _selectedItems.add(item.id);
                          } else {
                            _selectedItems.remove(item.id);
                          }
                        });
                      },
                      activeColor: const Color(0xFF007185),
                    ),
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedItems.remove(item.id);
                        } else {
                          _selectedItems.add(item.id);
                        }
                      });
                    },
                  ),
                );
              }),
            ],
          ),
        ),
        _bottomButton(
          'Continue',
          _selectedItems.isNotEmpty,
          () => setState(() => _step = 2),
        ),
      ],
    );
  }

  // Step 2: Reason
  Widget _buildSelectReason() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: const Text('Why are you returning?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              Container(
                color: Colors.white,
                child: Column(
                  children: _returnReasons.map((reason) {
                    final isSelected = _selectedReason == reason;
                    return Column(
                      children: [
                        ListTile(
                          leading: Icon(
                            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                            color: isSelected ? const Color(0xFF007185) : Colors.grey,
                            size: 22,
                          ),
                          title: Text(reason, style: const TextStyle(fontSize: 14)),
                          dense: true,
                          onTap: () => setState(() => _selectedReason = reason),
                        ),
                        Divider(height: 1, indent: 56, color: Colors.grey.shade200),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 2),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Additional comments (optional)',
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
              ),
            ],
          ),
        ),
        _bottomButton(
          'Continue',
          _selectedReason != null,
          () => setState(() => _step = 3),
        ),
      ],
    );
  }

  // Step 3: Schedule Pickup
  Widget _buildSchedulePickup() {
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
                    const Text('Schedule Pickup',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Choose a convenient time for our courier to collect the item',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Refund method
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Refund Method',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF067D62).withAlpha(10),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF067D62).withAlpha(40)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.account_balance_wallet, color: Color(0xFF067D62), size: 20),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('ShopEasy Pay Balance',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                Text('Instant refund to your wallet',
                                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),
                          Icon(Icons.check_circle, color: const Color(0xFF067D62), size: 22),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.credit_card, color: Colors.grey, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Original Payment Method',
                                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                                Text('5-7 business days',
                                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              // Pickup slots
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Pickup Time',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...List.generate(_pickupSlots.length, (i) {
                      final slot = _pickupSlots[i];
                      final slotKey = '${slot['date']} ${slot['time']}';
                      final isSelected = _selectedPickupSlot == slotKey;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedPickupSlot = slotKey),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF007185).withAlpha(10)
                                : Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF007185)
                                  : Colors.grey.shade200,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                                color: isSelected ? const Color(0xFF007185) : Colors.grey,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(slot['date']!,
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                  Text(slot['time']!,
                                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                ],
                              ),
                              const Spacer(),
                              const Text('FREE',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF067D62),
                                  )),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
        _bottomButton(
          'Submit Return Request',
          _selectedPickupSlot != null,
          () => setState(() => _step = 4),
        ),
      ],
    );
  }

  // Confirmation
  Widget _buildConfirmation() {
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
              const Text('Return Request Submitted!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(
                'Your return request has been submitted successfully. Our courier will pick up the item during your selected time slot.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.4),
              ),
              const SizedBox(height: 20),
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
                    _summaryRow('Return ID', 'RET-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}'),
                    const SizedBox(height: 8),
                    _summaryRow('Items', '${_selectedItems.length} item${_selectedItems.length > 1 ? 's' : ''}'),
                    const SizedBox(height: 8),
                    _summaryRow('Pickup', _selectedPickupSlot ?? ''),
                    const SizedBox(height: 8),
                    _summaryRow('Refund', 'ShopEasy Pay Balance'),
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

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _bottomButton(String label, bool enabled, VoidCallback onTap) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (_step > 0)
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  onPressed: () => setState(() => _step--),
                  child: const Text('Back', style: TextStyle(color: Colors.black87)),
                ),
              ),
            ),
          if (_step > 0) const SizedBox(width: 12),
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
                onPressed: enabled ? onTap : null,
                child: Text(label,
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
