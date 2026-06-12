class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final String description;
  bool isFavorite;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    required this.description,
    this.isFavorite = false,
    this.quantity = 1,
  });

  double get discount => ((originalPrice - price) / originalPrice * 100).roundToDouble();

  Product copyWith({
    String? id,
    String? name,
    String? category,
    double? price,
    double? originalPrice,
    String? imageUrl,
    String? description,
    bool? isFavorite,
    int? quantity,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
      quantity: quantity ?? this.quantity,
    )
  }
}