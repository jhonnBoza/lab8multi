class Product {
  const Product({
    required this.name,
    required this.price,
    this.description = '',
  });

  final String name;
  final String description;
  final double price;
}
