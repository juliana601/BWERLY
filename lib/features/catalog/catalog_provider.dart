import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/mock_data.dart';
import '../../models/product.dart';

const categories = [
  'Todos',
  'Hoodies',
  'Camisetas',
  'Pantalones',
  'Chaquetas',
  'Accesorios',
  'Calzado',
];

enum CatalogSort { original, ascending, descending, name }

class CatalogState {
  final String query, category;
  final CatalogSort sort;
  const CatalogState({
    this.query = '',
    this.category = 'Todos',
    this.sort = CatalogSort.original,
  });
}

final catalogProvider = NotifierProvider<CatalogNotifier, CatalogState>(
  CatalogNotifier.new,
);

class CatalogNotifier extends Notifier<CatalogState> {
  @override
  CatalogState build() => const CatalogState();
  void search(String q) => state = CatalogState(
    query: q,
    category: state.category,
    sort: state.sort,
  );
  void category(String c) =>
      state = CatalogState(query: state.query, category: c, sort: state.sort);
  void sort(CatalogSort s) => state = CatalogState(
    query: state.query,
    category: state.category,
    sort: s,
  );
}

String normalize(String s) =>
    s.toLowerCase().trim().replaceAll(RegExp(r'\s+'), ' ');
final catalogResultsProvider = Provider<List<Product>>((ref) {
  final s = ref.watch(catalogProvider);
  final q = normalize(s.query);
  final items = MockData.products
      .where(
        (p) =>
            (s.category == 'Todos' || p.category == s.category) &&
            q
                .split(' ')
                .every(
                  (word) => normalize(
                    '${p.name} ${p.brand} ${p.category} ${p.description}',
                  ).contains(word),
                ),
      )
      .toList();
  switch (s.sort) {
    case CatalogSort.original:
      break;
    case CatalogSort.ascending:
      items.sort((a, b) => a.price.compareTo(b.price));
    case CatalogSort.descending:
      items.sort((a, b) => b.price.compareTo(a.price));
    case CatalogSort.name:
      items.sort((a, b) => a.name.compareTo(b.name));
  }
  return List.unmodifiable(items);
});
