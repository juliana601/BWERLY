import '../models/product.dart';
import '../models/post.dart';

class MockData {
  static const hoodie = Product(
    id: 'p001',
    name: 'Hoodie urbano',
    price: 129900,
    image: 'assets/images/hoodie.jpg',
    sizes: ['S', 'M', 'L', 'XL'],
    description: 'Hoodie de estilo urbano color lavanda.',
    brand: 'Marca local',
  );

  static const posts = [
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
