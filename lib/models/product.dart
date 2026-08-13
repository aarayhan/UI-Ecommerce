class Product {
  final String id;
  final String name;
  final String description;
  final String details;
  final double price;
  final String discount;
  final String image;
  final double rating;
  bool isFavorite;
  final String brand;
  final String category;
  final int stock;
  final List<String> sizes;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.details,
    required this.price,
    required this.discount,
    required this.image,
    required this.rating,
    required this.isFavorite,
    required this.brand,
    required this.category,
    required this.stock,
    required this.sizes,
  });
}
