import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'settings_detail_screen.dart';
import 'address_screen.dart';
import 'payment_methods_screen.dart';
import 'shopeasy_pay_screen.dart';
import 'prime_screen.dart';
import 'login_security_screen.dart';
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      appBar: AppBar(
        title: const Text('Your Account'),
        backgroundColor: const Color(0xFF84D8E3),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey.shade300,
                    child: const Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Consumer<AuthProvider>(
                    builder: (_, auth, __) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          auth.userName,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text('user@example.com'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildSection([
              _buildListTile('Login & Security', 'Edit login, name, and mobile number', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginSecurityScreen()));
              }),
              _buildListTile('Your Addresses', 'Edit addresses for orders and gifts', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AddressScreen()));
              }),
              _buildListTile('Payment Options', 'Edit or add payment methods', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentMethodsScreen()));
              }),
              _buildListTile('ShopEasy Pay balance', 'Add money to your balance', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopEasyPayScreen()));
              }),
            ]),
            const SizedBox(height: 8),
            _buildSection([
              _buildListTile('Manage Prime', 'View your benefits and payment settings', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopEasyPrimeScreen()));
              }),
              _buildListTile('Memberships & Subscriptions', '', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsDetailScreen(title: 'Memberships & Subscriptions', icon: Icons.card_membership)));
              }),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(List<Widget> children) {
    return Container(
      color: Colors.white,
      child: Column(children: children),
    );
  }

  Widget _buildListTile(String title, String subtitle, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          onTap: onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }
}
