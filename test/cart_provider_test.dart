import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bwerly_mobile/data/mock_data.dart';
import 'package:bwerly_mobile/features/cart/cart_provider.dart';

void main() {
  test('Agrega un producto al carrito', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(cartProvider.notifier).add(MockData.hoodie, 'M');

    expect(container.read(cartCountProvider), 1);
    expect(container.read(cartTotalProvider), 129900);
  });

  test('Agrupa productos de la misma talla', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(cartProvider.notifier);

    notifier.add(MockData.hoodie, 'M');
    notifier.add(MockData.hoodie, 'M');

    expect(container.read(cartProvider).length, 1);
    expect(container.read(cartCountProvider), 2);
    expect(container.read(cartTotalProvider), 259800);
  });

  test('Separa productos con tallas diferentes', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(cartProvider.notifier);

    notifier.add(MockData.hoodie, 'M');
    notifier.add(MockData.hoodie, 'L');

    expect(container.read(cartProvider).length, 2);
  });

  test('Elimina un producto al reducir cantidad a cero', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(cartProvider.notifier);

    notifier.add(MockData.hoodie, 'M');
    notifier.changeQuantity(0, -1);

    expect(container.read(cartProvider), isEmpty);
    expect(container.read(cartTotalProvider), 0);
  });
}
