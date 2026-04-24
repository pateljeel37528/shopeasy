import 'package:flutter/material.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() => _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState extends State<NotificationPreferencesScreen> {
  // Push Notifications
  bool _pushOrders = true;
  bool _pushDeals = true;
  bool _pushDelivery = true;
  bool _pushPriceDrop = false;
  bool _pushRestock = true;
  bool _pushRecommendations = false;

  // Email Notifications
  bool _emailOrders = true;
  bool _emailDeals = false;
  bool _emailNewsletter = true;
  bool _emailReview = true;

  // SMS
  bool _smsOrders = true;
  bool _smsDeals = false;
  final bool _smsOtp = true;

  // Do Not Disturb
  bool _dndEnabled = false;
  TimeOfDay _dndStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _dndEnd = const TimeOfDay(hour: 7, minute: 0);

  String _formatTime(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    final p = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$h:$m $p';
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
          title: const Text('Notification Preferences',
              style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: ListView(
        children: [
          // Summary banner
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF007185).withAlpha(20),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.notifications_active, size: 26, color: Color(0xFF007185)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Stay Updated',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(
                        'Choose how and when you want to hear from us',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Push Notifications
          _sectionHeader('Push Notifications', Icons.phone_android),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _toggleTile('Order Updates', 'Get notified about order status changes',
                    _pushOrders, (v) => setState(() => _pushOrders = v)),
                _toggleTile('Deals & Offers', 'Flash sales, lightning deals & daily offers',
                    _pushDeals, (v) => setState(() => _pushDeals = v)),
                _toggleTile('Delivery Tracking', 'Real-time delivery status & ETA updates',
                    _pushDelivery, (v) => setState(() => _pushDelivery = v)),
                _toggleTile('Price Drop Alerts', 'Get notified when wishlist items drop in price',
                    _pushPriceDrop, (v) => setState(() => _pushPriceDrop = v)),
                _toggleTile('Back in Stock', 'Alerts when out-of-stock items are available again',
                    _pushRestock, (v) => setState(() => _pushRestock = v)),
                _toggleTile('Recommendations', 'Personalized product suggestions',
                    _pushRecommendations, (v) => setState(() => _pushRecommendations = v)),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Email Notifications
          _sectionHeader('Email Notifications', Icons.email_outlined),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _toggleTile('Order Confirmations', 'Receipts and shipping confirmations',
                    _emailOrders, (v) => setState(() => _emailOrders = v)),
                _toggleTile('Deals & Promotions', 'Weekly deals and promotional emails',
                    _emailDeals, (v) => setState(() => _emailDeals = v)),
                _toggleTile('Newsletter', 'Monthly newsletter with trending products',
                    _emailNewsletter, (v) => setState(() => _emailNewsletter = v)),
                _toggleTile('Review Reminders', 'Reminders to review purchased products',
                    _emailReview, (v) => setState(() => _emailReview = v)),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // SMS Notifications
          _sectionHeader('SMS Notifications', Icons.sms_outlined),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _toggleTile('Order & Delivery SMS', 'Order confirmation & delivery updates',
                    _smsOrders, (v) => setState(() => _smsOrders = v)),
                _toggleTile('Promotional SMS', 'Exclusive deals via text message',
                    _smsDeals, (v) => setState(() => _smsDeals = v)),
                _toggleTile('OTP & Security', 'Two-factor authentication codes',
                    _smsOtp, null),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // DND
          _sectionHeader('Do Not Disturb', Icons.do_not_disturb_on_outlined),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Enable DND',
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                          Text(
                            'Pause all non-essential notifications during scheduled hours',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _dndEnabled,
                      onChanged: (v) => setState(() => _dndEnabled = v),
                      activeThumbColor: const Color(0xFF007185),
                    ),
                  ],
                ),
                if (_dndEnabled) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final t = await showTimePicker(
                              context: context,
                              initialTime: _dndStart,
                            );
                            if (t != null) setState(() => _dndStart = t);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children: [
                                Text('From',
                                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                const SizedBox(height: 4),
                                Text(_formatTime(_dndStart),
                                    style: const TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(Icons.arrow_forward, size: 20, color: Colors.grey.shade400),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final t = await showTimePicker(
                              context: context,
                              initialTime: _dndEnd,
                            );
                            if (t != null) setState(() => _dndEnd = t);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children: [
                                Text('To',
                                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                const SizedBox(height: 4),
                                Text(_formatTime(_dndEnd),
                                    style: const TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Save button
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0C14B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Notification preferences saved!'),
                      behavior: SnackBarBehavior.floating,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text('Save Preferences',
                    style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, IconData icon) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF007185)),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _toggleTile(String title, String subtitle, bool value, ValueChanged<bool>? onChanged) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Switch(
                value: value,
                onChanged: onChanged,
                activeThumbColor: const Color(0xFF007185),
              ),
            ],
          ),
        ),
        Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade200),
      ],
    );
  }
}
