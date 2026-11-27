class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final int stock;
  final String thumbnail;
  final double rating;
  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.stock,
    required this.price,
    required this.thumbnail,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? "",
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      category: json['category'] ?? "",
      stock: json['stock'] ?? "",
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      thumbnail: json['thumbnail'] ?? "",
    );
  }
}
