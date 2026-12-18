import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bwerly_mobile/features/profile/profile_provider.dart';

void main() {
  test('Edita perfil', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(profileProvider.notifier);
    expect(n.edit(' Dani ', ' Moda '), isTrue);
    expect(c.read(profileProvider).name, 'Dani');
    expect(c.read(profileProvider).bio, 'Moda');
  });
  test('Rechaza nombre vacío', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(profileProvider.notifier);
    expect(n.edit(' ', 'Moda'), isFalse);
    expect(c.read(profileProvider).name, 'Usuario Bwerly');
  });
}
