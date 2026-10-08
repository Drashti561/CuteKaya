class Product {
  final String title;
  final String subtitle;
  final String price;
  final String image;
  final String? tag;
  final String description; // Description Page માટે

  Product({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
    this.tag,
    required this.description,
  });
}
