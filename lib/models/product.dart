class Product {
  final String id;
  final String name;
  final int price;
  final String image;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.sizes,
  });
}