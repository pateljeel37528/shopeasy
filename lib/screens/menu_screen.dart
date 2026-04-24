import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'category_screen.dart';
import 'settings_detail_screen.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';
import 'prime_screen.dart';
import 'customer_service_screen.dart';
import 'account_screen.dart';
import 'shopeasy_pay_screen.dart';
import 'gift_cards_screen.dart';
import 'sell_on_shopeasy_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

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
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha(150),
                ),
                child: const Icon(Icons.person, size: 22),
              ),
              const SizedBox(width: 10),
              Consumer<AuthProvider>(
                builder: (_, auth, child) => Text(
                  'Hello, ${auth.userName}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        children: [
          // Trending
          _sectionTitle('Trending'),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _menuItem(context, 'Best Sellers', Icons.trending_up, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'All')));
                }),
                _menuItem(context, 'New Releases', Icons.fiber_new, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'All')));
                }),
                _menuItem(context, 'Movers and Shakers', Icons.speed, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'All')));
                }),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Shop by Category
          _sectionTitle('Shop by Category'),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _menuItem(context, 'Electronics', Icons.computer, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Electronics')));
                }),
                _menuItem(context, 'Fashion & Accessories', Icons.checkroom, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Accessories')));
                }),
                _menuItem(context, 'Home & Kitchen', Icons.home, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Home')));
                }),
                _menuItem(context, 'Footwear', Icons.directions_run, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Footwear')));
                }),
                _menuItem(context, 'Beauty & Personal Care', Icons.face, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Beauty')));
                }),
                _menuItem(context, 'Books', Icons.menu_book, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Books')));
                }),
                _menuItem(context, 'Sports & Outdoors', Icons.fitness_center, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'Sports')));
                }),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Programs & Features
          _sectionTitle('Programs & Features'),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _menuItem(context, 'ShopEasy Prime', Icons.workspace_premium, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const ShopEasyPrimeScreen(),
                  ));
                }),
                _menuItem(context, 'ShopEasy Pay', Icons.account_balance_wallet, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const ShopEasyPayScreen(),
                  ));
                }),
                _menuItem(context, 'Gift Cards', Icons.card_giftcard, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const GiftCardsScreen(),
                  ));
                }),
                _menuItem(context, 'Sell on ShopEasy', Icons.storefront, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const SellOnShopEasyScreen(),
                  ));
                }),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Help & Settings
          _sectionTitle('Help & Settings'),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _menuItem(context, 'Your Account', Icons.person_outline, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const AccountScreen(),
                  ));
                }),
                _menuItem(context, 'Your Orders', Icons.inventory_2_outlined, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen()));
                }),
                _menuItem(context, 'Your Wish Lists', Icons.favorite_border, () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WishlistScreen()));
                }),
                _menuItem(context, 'Customer Service', Icons.headset_mic, () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const CustomerServiceScreen(),
                  ));
                }),
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.red.shade700, size: 22),
                  title: Text('Sign Out', style: TextStyle(color: Colors.red.shade700, fontSize: 14)),
                  dense: true,
                  onTap: () {
                    Provider.of<AuthProvider>(context, listen: false).logout();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _menuItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black87, size: 22),
          title: Text(title, style: const TextStyle(fontSize: 14)),
          trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          dense: true,
          onTap: onTap,
        ),
        Divider(height: 1, indent: 56, color: Colors.grey.shade200),
      ],
    );
  }
}
