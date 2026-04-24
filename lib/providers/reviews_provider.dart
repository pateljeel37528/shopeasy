import 'package:flutter/foundation.dart';
import '../models/review.dart';

class ReviewsProvider with ChangeNotifier {
  final List<Review> _reviews = [];

  List<Review> get allReviews => [..._reviews];

  /// Get all reviews for a specific product, newest first.
  List<Review> getReviewsForProduct(String productId) {
    return _reviews
        .where((r) => r.productId == productId)
        .toList()
      ..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  /// Average rating for a product from user reviews. Returns null if no reviews.
  double? getAverageRating(String productId) {
    final productReviews = _reviews.where((r) => r.productId == productId).toList();
    if (productReviews.isEmpty) return null;
    final total = productReviews.fold<int>(0, (sum, r) => sum + r.rating);
    return total / productReviews.length;
  }

  /// Count of user reviews for a product.
  int getReviewCount(String productId) {
    return _reviews.where((r) => r.productId == productId).length;
  }

  void addReview(Review review) {
    _reviews.insert(0, review);
    notifyListeners();
  }
}
