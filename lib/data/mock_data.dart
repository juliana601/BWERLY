import '../models/product.dart';
import '../models/post.dart';

class MockData {
  static const Product hoodie = Product(
    id: 'p001',
    name: 'Hoodie urbano',
    price: 129900,
    image: 'assets/images/hoodie.jpg',
    sizes: ['S', 'M', 'L', 'XL'],
  );

  static const List<Post> posts = [
    Post(
      id: 'post001',
      creator: '@valenstyle',
      description: 'Mi nuevo look con una marca local 💜',
      image: 'assets/images/creator.jpg',
      likes: 3800,
      product: hoodie,
    ),
  ];
}