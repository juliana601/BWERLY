import 'product.dart';

class Post {
  final String id;
  final String creator;
  final String description;
  final String image;
  final int likes;
  final Product product;

  const Post({
    required this.id,
    required this.creator,
    required this.description,
    required this.image,
    required this.likes,
    required this.product,
  });
}
