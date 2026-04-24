import 'package:flutter/foundation.dart';
import '../models/product.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => [..._items];

  bool isFavorite(String id) {
    return _items.any((prod) => prod.id == id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _items.removeWhere((prod) => prod.id == product.id);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
