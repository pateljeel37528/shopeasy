class Review {
  final String id;
  final String productId;
  final String userName;
  final int rating;
  final String title;
  final String body;
  final List<String> pros;
  final List<String> cons;
  final DateTime dateTime;

  Review({
    required this.id,
    required this.productId,
    required this.userName,
    required this.rating,
    required this.title,
    required this.body,
    this.pros = const [],
    this.cons = const [],
    required this.dateTime,
  });
}
