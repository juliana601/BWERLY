import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bwerly_mobile/features/comments/comments_provider.dart';

void main() {
  test('Publica comentario', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(commentsProvider.notifier);
    expect(n.add('post001', ' Hola '), isTrue);
    expect(c.read(commentsProvider)['post001']!.last.text, 'Hola');
    expect(c.read(commentsProvider)['post002']!.length, 2);
  });
  test('Rechaza vacío', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(commentsProvider.notifier);
    expect(n.add('post001', '   '), isFalse);
    expect(c.read(commentsProvider)['post001']!.length, 2);
  });
}
