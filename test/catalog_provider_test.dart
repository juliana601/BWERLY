import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bwerly_mobile/features/catalog/catalog_provider.dart';

void main() {
  test('Busca por nombre', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.search('Hoodie urbano');
    expect(c.read(catalogResultsProvider).single.id, 'p001');
  });
  test('Ignora mayúsculas y espacios', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.search('  HOODIE   URBANO ');
    expect(c.read(catalogResultsProvider).single.id, 'p001');
  });
  test('Filtra categoría', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.category('Calzado');
    expect(c.read(catalogResultsProvider).length, 2);
  });
  test('Orden ascendente', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.sort(CatalogSort.ascending);
    expect(c.read(catalogResultsProvider).first.price, 39900);
  });
  test('Combina búsqueda y filtro', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.search('urbano');
    n.category('Calzado');
    expect(c.read(catalogResultsProvider).single.id, 'p011');
  });
  test('Orden descendente', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(catalogProvider.notifier);
    n.sort(CatalogSort.descending);
    expect(c.read(catalogResultsProvider).first.price, 199900);
  });
}
