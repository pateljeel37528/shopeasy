class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final bool isPrime;
  final List<String> features;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.originalPrice = 0.0,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isPrime = true,
    this.features = const [],
  });

  double get discount {
    if (originalPrice > price && originalPrice > 0) {
      return ((originalPrice - price) / originalPrice * 100);
    }
    return 0;
  }
}
