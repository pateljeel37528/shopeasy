import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mock_data.dart';
import '../models/product.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  final PageController _bannerController = PageController();
  int _bannerIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Prime', 'icon': Icons.workspace_premium, 'color': const Color(0xFF1A98FF), 'category': 'All'},
    {'name': 'Fresh', 'icon': Icons.eco, 'color': const Color(0xFF067D62), 'category': 'Home'},
    {'name': 'Fashion', 'icon': Icons.checkroom, 'color': const Color(0xFF9C27B0), 'category': 'Accessories'},
    {'name': 'Electronics', 'icon': Icons.phone_android, 'color': const Color(0xFF455A64), 'category': 'Electronics'},
    {'name': 'Deals', 'icon': Icons.local_offer, 'color': const Color(0xFFCC0C39), 'category': 'All'},
    {'name': 'Home', 'icon': Icons.home_outlined, 'color': const Color(0xFF795548), 'category': 'Home'},
    {'name': 'Beauty', 'icon': Icons.face, 'color': const Color(0xFFE91E63), 'category': 'Beauty'},
    {'name': 'Books', 'icon': Icons.menu_book, 'color': const Color(0xFF00897B), 'category': 'Books'},
    {'name': 'Sports', 'icon': Icons.fitness_center, 'color': const Color(0xFFFF6D00), 'category': 'Sports'},
    {'name': 'Footwear', 'icon': Icons.directions_run, 'color': const Color(0xFF5C6BC0), 'category': 'Footwear'},
  ];

  @override
  void initState() {
    super.initState();
    _autoBanner();
  }

  void _autoBanner() {
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      final next = (_bannerIndex + 1) % 4;
      _bannerController.animateToPage(next, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      setState(() => _bannerIndex = next);
      _autoBanner();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = mockProducts.where((p) {
      return p.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    final deals = mockProducts.where((p) => p.discount >= 25).toList();
    final electronics = mockProducts.where((p) => p.category == 'Electronics').toList();
    final topRated = mockProducts.where((p) => p.rating >= 4.6).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            floating: true,
            snap: true,
            expandedHeight: 110,
            backgroundColor: const Color(0xFF84D8E3),
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF84D8E3), Color(0xFFA6E6CE)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            title: Container(
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(Icons.search, color: Color(0xFF007185), size: 26),
                  ),
                  Expanded(
                    child: TextField(
                      onChanged: (val) => setState(() => _searchQuery = val),
                      style: const TextStyle(fontSize: 15),
                      decoration: const InputDecoration(
                        hintText: 'Search ShopEasy',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.only(bottom: 10),
                        filled: false,
                      ),
                    ),
                  ),
                  Container(
                    height: 24,
                    width: 1,
                    color: Colors.grey.shade300,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.camera_alt_outlined, color: Color(0xFF007185), size: 22),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Icon(Icons.mic_none, color: Color(0xFF007185), size: 22),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(38),
              child: Container(
                height: 38,
                color: const Color(0xFFDBF0EE),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: const Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 18, color: Colors.black87),
                    SizedBox(width: 4),
                    Text('Deliver to User - New York 10001', style: TextStyle(fontSize: 13)),
                    Icon(Icons.arrow_drop_down, size: 20, color: Colors.black87),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: _searchQuery.isNotEmpty
            ? _buildSearchResults(filteredProducts)
            : _buildHomeContent(deals, electronics, topRated),
      ),
    );
  }

  Widget _buildSearchResults(List<Product> products) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            const Text('No results found', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            Text('Try a different search term', style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.58,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: products.length,
      itemBuilder: (ctx, i) => ProductCard(product: products[i]),
    );
  }

  Widget _buildHomeContent(List<Product> deals, List<Product> electronics, List<Product> topRated) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories Row
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 82,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                itemCount: _categories.length,
                itemBuilder: (ctx, i) => _categoryCircle(
                  _categories[i]['name'] as String,
                  _categories[i]['icon'] as IconData,
                  _categories[i]['color'] as Color,
                  _categories[i]['category'] as String,
                ),
              ),
            ),
          ),
          const SizedBox(height: 2),

          // Banner Carousel
          Container(
            color: Colors.white,
            child: Column(
              children: [
                SizedBox(
                  height: 180,
                  child: PageView(
                    controller: _bannerController,
                    onPageChanged: (i) => setState(() => _bannerIndex = i),
                    children: [
                      _bannerSlide(
                        '🎉 ShopEasy Grand Sale',
                        'Up to 70% off on top brands',
                        const Color(0xFF232F3E),
                        Colors.white,
                        'Shop now →',
                      ),
                      _bannerSlide(
                        '📱 Electronics Festival',
                        'Latest gadgets at best prices',
                        const Color(0xFF007185),
                        Colors.white,
                        'Explore deals →',
                      ),
                      _bannerSlide(
                        '👟 Fashion Week',
                        'New arrivals starting ₹999',
                        const Color(0xFF5C2D91),
                        Colors.white,
                        'Shop fashion →',
                      ),
                      _bannerSlide(
                        '🏠 Home Essentials',
                        'Everything your home needs',
                        const Color(0xFF067D62),
                        Colors.white,
                        'Discover more →',
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                    width: _bannerIndex == i ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _bannerIndex == i ? const Color(0xFF007185) : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),

          // Today's Deals
          _sectionHeader('Today\'s Deals', 'See all deals', categoryName: 'All'),
          Container(
            color: Colors.white,
            height: 232,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: deals.length,
              itemBuilder: (ctx, i) => _dealCard(deals[i]),
            ),
          ),
          const SizedBox(height: 2),

          // Keep Shopping For
          _sectionHeader('Keep shopping for', 'Browsing history'),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.0,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 4,
              itemBuilder: (ctx, i) => _keepShoppingCard(mockProducts[i]),
            ),
          ),
          const SizedBox(height: 2),

          // Top Picks in Electronics
          _sectionHeader('Top picks in Electronics', 'See more', categoryName: 'Electronics'),
          Container(
            color: Colors.white,
            height: 232,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: electronics.length,
              itemBuilder: (ctx, i) => _dealCard(electronics[i]),
            ),
          ),
          const SizedBox(height: 2),

          // Top Rated Products
          _sectionHeader('Top rated products', 'See more'),
          Container(
            color: Colors.white,
            height: 232,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: topRated.length,
              itemBuilder: (ctx, i) => _dealCard(topRated[i]),
            ),
          ),
          const SizedBox(height: 2),

          // All Products Grid
          _sectionHeader('Recommended for you', 'See all'),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.58,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: mockProducts.length,
              itemBuilder: (ctx, i) => ProductCard(product: mockProducts[i]),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, String actionText, {String? categoryName}) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => CategoryScreen(categoryName: categoryName ?? 'All'),
              ));
            },
            child: Text(actionText, style: const TextStyle(color: Color(0xFF007185), fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _dealCard(Product product) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
      ),
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(right: 10, bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(8),
                      child: Image.network(product.imageUrl, fit: BoxFit.contain, width: 155,
                          errorBuilder: (ctx, e, s) => const Center(child: Icon(Icons.image))),
                    ),
                  ),
                  if (product.discount > 0)
                    Positioned(
                      bottom: 6,
                      left: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: const BoxDecoration(
                          color: Color(0xFFCC0C39),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(4),
                            bottomRight: Radius.circular(4),
                          ),
                        ),
                        child: Text(
                          '${product.discount.toInt()}% off',
                          style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  // Wishlist heart
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Consumer<WishlistProvider>(
                      builder: (context, wishlist, child) {
                        final isFav = wishlist.isFavorite(product.id);
                        return GestureDetector(
                          onTap: () {
                            wishlist.toggleFavorite(product);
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
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(220),
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 3)],
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.grey.shade600,
                              size: 16,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            if (product.isPrime)
              const Row(
                children: [
                  Icon(Icons.check, color: Color(0xFFFFA41C), size: 12),
                  SizedBox(width: 1),
                  Text('prime', style: TextStyle(color: Color(0xFF1A98FF), fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontSize: 11)),
                ],
              ),
            const SizedBox(height: 2),
            Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('₹', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                Text(product.price.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _keepShoppingCard(Product product) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      color: Colors.white,
                      child: Image.network(product.imageUrl, fit: BoxFit.contain,
                          errorBuilder: (ctx, e, s) => const Center(child: Icon(Icons.image))),
                    ),
                  ),
                  // Wishlist heart
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Consumer<WishlistProvider>(
                      builder: (context, wishlist, child) {
                        final isFav = wishlist.isFavorite(product.id);
                        return GestureDetector(
                          onTap: () {
                            wishlist.toggleFavorite(product);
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
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(220),
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 3)],
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.grey.shade600,
                              size: 16,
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
              padding: const EdgeInsets.all(8.0),
              child: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryCircle(String title, IconData icon, Color color, String categoryName) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => CategoryScreen(categoryName: categoryName),
        ));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withAlpha(25),
                border: Border.all(color: color.withAlpha(60), width: 1.5),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _bannerSlide(String headline, String subtitle, Color bgColor, Color textColor, String cta) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(30), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(headline, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 6),
            Text(subtitle, style: TextStyle(fontSize: 14, color: textColor.withAlpha(200))),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFF0C14B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(cta, style: const TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}
