import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/routes/app_navigation.dart';
import '../../core/utils/currency_formatter.dart';
import '../social/social_provider.dart';
import '../product/product_sheet.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(savedPostsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guardados'),
        actions: const [CartAction()],
      ),
      bottomNavigationBar: const AppNavigation(index: 3),
      body: posts.isEmpty
          ? const Center(child: Text('No tienes publicaciones guardadas.'))
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, i) {
                final p = posts[i];
                return Card(
                  child: ListTile(
                    leading: Image.asset(
                      p.image,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const Icon(Icons.image),
                    ),
                    title: Text(p.product.name),
                    subtitle: Text(
                      '${p.creator} · ${formatCOP(p.product.price)}',
                    ),
                    onTap: () => showProductSheet(context, p.product),
                    trailing: IconButton(
                      tooltip: 'Quitar de guardados',
                      icon: const Icon(Icons.bookmark_remove),
                      onPressed: () =>
                          ref.read(socialProvider.notifier).save(p.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
