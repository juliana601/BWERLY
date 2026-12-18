import '../models/product.dart';
import '../models/post.dart';
import '../models/creator.dart';

class MockData {
  static const hoodie = Product(
    id: 'p001',
    name: 'Hoodie urbano',
    price: 129900,
    image: 'assets/images/hoodie.jpg',
    sizes: ['S', 'M', 'L', 'XL'],
    description: 'Hoodie de estilo urbano color lavanda.',
    brand: 'Marca local',
    category: 'Hoodies',
  );
  static const products = [
    hoodie,
    Product(
      id: 'p002',
      name: 'Hoodie oversize',
      price: 149900,
      image: 'assets/images/product_02.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Hoodie oversize para combinar a diario.',
      brand: 'Distrito',
      category: 'Hoodies',
    ),
    Product(
      id: 'p003',
      name: 'Camiseta básica',
      price: 49900,
      image: 'assets/images/product_03.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Camiseta básica para combinar a diario.',
      brand: 'Nativa',
      category: 'Camisetas',
    ),
    Product(
      id: 'p004',
      name: 'Camiseta estampada',
      price: 69900,
      image: 'assets/images/product_04.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Camiseta estampada para combinar a diario.',
      brand: 'Marca local',
      category: 'Camisetas',
    ),
    Product(
      id: 'p005',
      name: 'Pantalón cargo',
      price: 119900,
      image: 'assets/images/product_05.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Pantalón cargo para combinar a diario.',
      brand: 'Distrito',
      category: 'Pantalones',
    ),
    Product(
      id: 'p006',
      name: 'Jean wide leg',
      price: 139900,
      image: 'assets/images/product_06.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Jean wide leg para combinar a diario.',
      brand: 'Nativa',
      category: 'Pantalones',
    ),
    Product(
      id: 'p007',
      name: 'Chaqueta denim',
      price: 169900,
      image: 'assets/images/product_07.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Chaqueta denim para combinar a diario.',
      brand: 'Marca local',
      category: 'Chaquetas',
    ),
    Product(
      id: 'p008',
      name: 'Chaqueta bomber',
      price: 189900,
      image: 'assets/images/product_08.jpg',
      sizes: ['S', 'M', 'L', 'XL'],
      description: 'Chaqueta bomber para combinar a diario.',
      brand: 'Distrito',
      category: 'Chaquetas',
    ),
    Product(
      id: 'p009',
      name: 'Gorra urbana',
      price: 39900,
      image: 'assets/images/product_09.jpg',
      sizes: ['Única'],
      description: 'Gorra urbana para combinar a diario.',
      brand: 'Nativa',
      category: 'Accesorios',
    ),
    Product(
      id: 'p010',
      name: 'Bolso casual',
      price: 89900,
      image: 'assets/images/product_10.jpg',
      sizes: ['Única'],
      description: 'Bolso casual para combinar a diario.',
      brand: 'Marca local',
      category: 'Accesorios',
    ),
    Product(
      id: 'p011',
      name: 'Tenis urbanos',
      price: 199900,
      image: 'assets/images/product_11.jpg',
      sizes: ['36', '37', '38', '39', '40', '41', '42', '43'],
      description: 'Tenis urbanos para combinar a diario.',
      brand: 'Distrito',
      category: 'Calzado',
    ),
    Product(
      id: 'p012',
      name: 'Tenis clásicos',
      price: 179900,
      image: 'assets/images/product_12.jpg',
      sizes: ['36', '37', '38', '39', '40', '41', '42', '43'],
      description: 'Tenis clásicos para combinar a diario.',
      brand: 'Nativa',
      category: 'Calzado',
    ),
  ];
  static const creators = [
    Creator('@valenstyle', 'Valentina', 'assets/images/creator.jpg'),
    Creator('@nico.urbano', 'Nicolás', 'assets/images/avatar_nico.jpg'),
    Creator('@luna.look', 'Luna', 'assets/images/avatar_luna.jpg'),
  ];
  static final posts = List<Post>.unmodifiable(
    List.generate(
      6,
      (i) => Post(
        id: 'post00${i + 1}',
        creator: creators[i % 3].handle,
        description: i == 0
            ? 'Mi nuevo look con una marca local 💜'
            : 'Inspiración urbana: ${products[i].name}',
        image: i == 0 ? 'assets/images/creator.jpg' : products[i].image,
        likes: i == 0 ? 3800 : 120 + i * 43,
        product: products[i],
      ),
    ),
  );
}
