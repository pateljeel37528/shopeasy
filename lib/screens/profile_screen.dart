import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/orders_provider.dart';
import '../providers/wishlist_provider.dart';
import '../models/mock_data.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';
import 'settings_detail_screen.dart';
import 'product_details_screen.dart';
import 'category_screen.dart';
import 'address_screen.dart';
import 'payment_methods_screen.dart';
import 'prime_screen.dart';
import 'notification_preferences_screen.dart';
import 'customer_service_screen.dart';
import 'account_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                padding: const EdgeInsets.all(6),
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
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, size: 24),
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No new notifications'),
                    duration: Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.search, size: 24),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const CategoryScreen(categoryName: 'All'),
                ));
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Quick Actions Grid
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(14),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3,
                children: [
                  _actionButton(context, 'Your Orders', Icons.inventory_2_outlined, () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen()));
                  }),
                  _actionButton(context, 'Buy Again', Icons.refresh, () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen()));
                  }),
                  _actionButton(context, 'Your Account', Icons.person_outline, () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const AccountScreen(),
                    ));
                  }),
                  _actionButton(context, 'Your Lists', Icons.favorite_border, () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WishlistScreen()));
                  }),
                ],
              ),
            ),
            const SizedBox(height: 2),

            // Recent Orders
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Your Orders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen())),
                        child: const Text('See all', style: TextStyle(color: Color(0xFF007185))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Consumer<OrdersProvider>(
                    builder: (ctx, ordersData, _) {
                      if (ordersData.orders.isEmpty) {
                        return Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.local_shipping_outlined, color: Colors.grey, size: 28),
                                SizedBox(height: 4),
                                Text('No recent orders', style: TextStyle(color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                          ),
                        );
                      }
                      return SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: ordersData.orders.length > 5 ? 5 : ordersData.orders.length,
                          itemBuilder: (ctx, i) {
                            final order = ordersData.orders[i];
                            return GestureDetector(
                              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrdersScreen())),
                              child: Container(
                                width: 100,
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey.shade200),
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.grey.shade50,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.local_shipping_outlined, color: Color(0xFF007185), size: 24),
                                    const SizedBox(height: 4),
                                    Text('₹${order.amount.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                    Text('${order.products.length} items', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 2),

            // Keep shopping for
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Keep shopping for', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CategoryScreen(categoryName: 'All'))),
                    child: const Text('Browsing history', style: TextStyle(color: Color(0xFF007185), fontSize: 14)),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: mockProducts.length > 8 ? 8 : mockProducts.length,
                itemBuilder: (ctx, i) => GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: mockProducts[i])),
                  ),
                  child: Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(4),
                                  child: Image.network(mockProducts[i].imageUrl, fit: BoxFit.contain,
                                      errorBuilder: (c, e, s) => const Icon(Icons.image)),
                                ),
                              ),
                              Positioned(
                                top: 2,
                                right: 2,
                                child: Consumer<WishlistProvider>(
                                  builder: (context, wishlist, child) {
                                    final isFav = wishlist.isFavorite(mockProducts[i].id);
                                    return GestureDetector(
                                      onTap: () {
                                        wishlist.toggleFavorite(mockProducts[i]);
                                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                                            duration: const Duration(seconds: 1),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withAlpha(220),
                                          shape: BoxShape.circle,
                                          boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 3)],
                                        ),
                                        child: Icon(
                                          isFav ? Icons.favorite : Icons.favorite_border,
                                          color: isFav ? Colors.red : Colors.grey.shade600,
                                          size: 14,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            '₹${mockProducts[i].price.toStringAsFixed(0)}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 2),

            // Settings List
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  _settingsTile(context, 'Your Addresses', Icons.location_on_outlined),
                  _settingsTile(context, 'Payment Methods', Icons.credit_card_outlined),
                  _settingsTile(context, 'ShopEasy Prime', Icons.workspace_premium),
                  _settingsTile(context, 'Notification Preferences', Icons.notifications_outlined),
                  _settingsTile(context, 'Customer Service', Icons.headset_mic_outlined),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout, color: Color(0xFFCC0C39)),
                    title: const Text('Sign Out', style: TextStyle(color: Color(0xFFCC0C39))),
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
      ),
    );
  }

  Widget _actionButton(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: const Color(0xFF007185)),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile(BuildContext context, String title, IconData icon) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black87, size: 22),
          title: Text(title, style: const TextStyle(fontSize: 14)),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          dense: true,
          onTap: () {
            Widget screen;
            switch (title) {
              case 'Your Addresses':
                screen = const AddressScreen();
                break;
              case 'Payment Methods':
                screen = const PaymentMethodsScreen();
                break;
              case 'ShopEasy Prime':
                screen = const ShopEasyPrimeScreen();
                break;
              case 'Notification Preferences':
                screen = const NotificationPreferencesScreen();
                break;
              case 'Customer Service':
                screen = const CustomerServiceScreen();
                break;
              case 'Your Account':
                screen = const AccountScreen();
                break;
              default:
                screen = SettingsDetailScreen(title: title, icon: icon);
            }
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
          },
        ),
        const Divider(height: 1),
      ],
    );
  }
}
