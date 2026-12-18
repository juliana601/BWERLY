import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/product.dart';
import '../../models/cart_item.dart';

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  void add(Product product, String size) {
    if (!product.sizes.contains(size)) return;

    final index = state.indexWhere(
      (item) => item.product.id == product.id && item.size == size,
    );

    if (index == -1) {
      state = [...state, CartItem(product: product, size: size)];
      return;
    }

    final items = [...state];

    items[index] = items[index].copyWith(quantity: items[index].quantity + 1);

    state = items;
  }

  void remove(int index) {
    if (index < 0 || index >= state.length) return;

    state = [
      for (int i = 0; i < state.length; i++)
        if (i != index) state[i],
    ];
  }

  void changeQuantity(int index, int change) {
    if (index < 0 || index >= state.length) return;

    final quantity = state[index].quantity + change;

    if (quantity <= 0) {
      remove(index);
      return;
    }

    final items = [...state];

    items[index] = items[index].copyWith(quantity: quantity);

    state = items;
  }

  void clear() {
    state = [];
  }
}

final cartTotalProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);

  return items.fold<int>(0, (total, item) => total + item.subtotal);
});

final cartCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);

  return items.fold<int>(0, (total, item) => total + item.quantity);
});
