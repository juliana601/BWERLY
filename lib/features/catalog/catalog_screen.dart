import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/routes/app_navigation.dart';
import 'catalog_provider.dart';
import 'product_card.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  final bool searchMode;
  const CatalogScreen({super.key, this.searchMode = false});
  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  late final TextEditingController controller;
  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: ref.read(catalogProvider).query);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogProvider);
    final results = ref.watch(catalogResultsProvider);
    final notifier = ref.read(catalogProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.searchMode ? 'Buscar' : 'Productos'),
        actions: const [CartAction()],
      ),
      bottomNavigationBar: AppNavigation(index: widget.searchMode ? 2 : 1),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: controller,
                  onChanged: notifier.search,
                  decoration: InputDecoration(
                    hintText: 'Buscar prendas, marcas y categorías',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      tooltip: 'Limpiar',
                      onPressed: () {
                        controller.clear();
                        notifier.search('');
                      },
                      icon: const Icon(Icons.clear),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    for (final c in categories)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(c),
                          selected: state.category == c,
                          onSelected: (_) => notifier.category(c),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('${results.length} resultados'),
                    DropdownButton<CatalogSort>(
                      value: state.sort,
                      onChanged: (s) {
                        if (s != null) notifier.sort(s);
                      },
                      items: const [
                        DropdownMenuItem(
                          value: CatalogSort.original,
                          child: Text('Predeterminado'),
                        ),
                        DropdownMenuItem(
                          value: CatalogSort.ascending,
                          child: Text('Menor precio'),
                        ),
                        DropdownMenuItem(
                          value: CatalogSort.descending,
                          child: Text('Mayor precio'),
                        ),
                        DropdownMenuItem(
                          value: CatalogSort.name,
                          child: Text('Nombre A–Z'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (widget.searchMode && state.query.trim().isEmpty)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text('Escribe para buscar o explora el catálogo.'),
                ),
              Expanded(
                child: results.isEmpty
                    ? const Center(child: Text('No encontramos productos.'))
                    : LayoutBuilder(
                        builder: (context, box) => GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: box.maxWidth >= 900
                                    ? 4
                                    : box.maxWidth >= 600
                                    ? 3
                                    : 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                mainAxisExtent: 260,
                              ),
                          itemCount: results.length,
                          itemBuilder: (_, i) =>
                              ProductCard(product: results[i]),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
