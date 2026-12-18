import 'product.dart';

class CartItem {
  final Product product;
  final String size;
  final int quantity;

  const CartItem({
    required this.product,
    required this.size,
    this.quantity = 1,
  });

  int get subtotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }
}
