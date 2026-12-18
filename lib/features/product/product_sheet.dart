import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/product.dart';
import '../../core/utils/currency_formatter.dart';
import '../cart/cart_provider.dart';

void showProductSheet(BuildContext context, Product product) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => ProductSheet(product: product),
  );
}

class ProductSheet extends ConsumerStatefulWidget {
  final Product product;

  const ProductSheet({super.key, required this.product});

  @override
  ConsumerState<ProductSheet> createState() => _ProductSheetState();
}

class _ProductSheetState extends ConsumerState<ProductSheet> {
  String? selectedSize;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                product.image,
                height: 190,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.checkroom, size: 100),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              formatCOP(product.price),
              style: const TextStyle(
                color: Color(0xFF7000F5),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(product.brand),
            Text(product.description),
            const SizedBox(height: 16),
            const Text(
              'Selecciona tu talla',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children: product.sizes.map((size) {
                return ChoiceChip(
                  label: Text(size),
                  selected: selectedSize == size,
                  onSelected: (_) {
                    setState(() {
                      selectedSize = size;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: selectedSize == null
                    ? null
                    : () {
                        ref
                            .read(cartProvider.notifier)
                            .add(product, selectedSize!);

                        final messenger = ScaffoldMessenger.of(context);

                        Navigator.pop(context);

                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text('Producto agregado al carrito'),
                          ),
                        );
                      },
                child: const Text('Agregar al carrito'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
