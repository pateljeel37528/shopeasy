import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;

import '../providers/cart_provider.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'cart_screen.dart';
import 'menu_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => MainNavigationScreenState();
}

class MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ProfileScreen(),
    CartScreen(),
    MenuScreen(),
  ];

  void switchToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -1))],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF007185),
          unselectedItemColor: Colors.black54,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.home_outlined, 0),
              activeIcon: _buildNavIcon(Icons.home, 0, active: true),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.person_outline, 1),
              activeIcon: _buildNavIcon(Icons.person, 1, active: true),
              label: 'You',
            ),
            BottomNavigationBarItem(
              icon: Consumer<CartProvider>(
                builder: (_, cart, ch) => badges.Badge(
                  position: badges.BadgePosition.topEnd(top: -10, end: -8),
                  showBadge: cart.totalItemCount > 0,
                  badgeStyle: const badges.BadgeStyle(badgeColor: Color(0xFFCC0C39)),
                  badgeAnimation: const badges.BadgeAnimation.scale(),
                  badgeContent: Text(
                    cart.totalItemCount.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
              ),
              activeIcon: Consumer<CartProvider>(
                builder: (_, cart, ch) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 30,
                      height: 3,
                      decoration: BoxDecoration(
                        color: const Color(0xFF007185),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 2),
                    badges.Badge(
                      position: badges.BadgePosition.topEnd(top: -10, end: -8),
                      showBadge: cart.totalItemCount > 0,
                      badgeStyle: const badges.BadgeStyle(badgeColor: Color(0xFFCC0C39)),
                      badgeAnimation: const badges.BadgeAnimation.scale(),
                      badgeContent: Text(
                        cart.totalItemCount.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                      child: const Icon(Icons.shopping_cart),
                    ),
                  ],
                ),
              ),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.menu, 3),
              activeIcon: _buildNavIcon(Icons.menu, 3, active: true),
              label: 'Menu',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavIcon(IconData icon, int index, {bool active = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (active)
          Container(
            width: 30,
            height: 3,
            decoration: BoxDecoration(
              color: const Color(0xFF007185),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        if (active) const SizedBox(height: 2),
        Icon(icon),
      ],
    );
  }
}
