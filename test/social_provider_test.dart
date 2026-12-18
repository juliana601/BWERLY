import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bwerly_mobile/features/social/social_provider.dart';

void main() {
  test('Guarda y elimina', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(socialProvider.notifier);
    n.save('post001');
    expect(c.read(savedPostsProvider).length, 1);
    n.save('post001');
    expect(c.read(savedPostsProvider), isEmpty);
  });
  test('No duplica guardados', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(socialProvider.notifier);
    n.save('post001');
    n.save('post002');
    n.save('post001');
    n.save('post001');
    expect(c.read(socialProvider).saved.length, 2);
  });
  test('Sigue y deja de seguir', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(socialProvider.notifier);
    n.follow('@valenstyle');
    expect(c.read(followingPostsProvider).length, 2);
    n.follow('@valenstyle');
    expect(c.read(followedCreatorsProvider), isEmpty);
  });
  test('Actualiza likes', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(socialProvider.notifier);
    n.like('post001');
    expect(c.read(socialProvider).likes.contains('post001'), isTrue);
    n.like('post001');
    expect(c.read(socialProvider).likes, isEmpty);
  });
}
