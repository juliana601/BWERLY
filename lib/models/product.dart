class Product {
  final String id;
  final String name;
  final int price;
  final String image;
  final List<String> sizes;
  final String description;
  final String brand;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.sizes,
    this.description = '',
    this.brand = 'Marca local',
    this.category = 'Hoodies',
  });
}
