import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/mock_data.dart';
import 'features/cart/cart_provider.dart';
import 'features/cart/cart_screen.dart';

void main() {
  runApp(const ProviderScope(child: JulianaPreview()));
}

class JulianaPreview extends StatelessWidget {
  const JulianaPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF7000F5),
      ),
      home: const CartTestScreen(),
    );
  }
}

class CartTestScreen extends ConsumerWidget {
  const CartTestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pruebas del carrito')),
      body: Center(
        child: FilledButton(
          onPressed: () {
            ref.read(cartProvider.notifier).add(MockData.hoodie, 'M');

            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
          child: const Text('Agregar producto de prueba'),
        ),
      ),
    );
  }
}
