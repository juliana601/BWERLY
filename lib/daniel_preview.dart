import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'features/feed/feed_screen.dart';

final previewRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, _) => const FeedScreen()),
    GoRoute(
      path: '/cart',
      builder: (_, _) => const Scaffold(
        body: Center(child: Text('Carrito en desarrollo por Juliana')),
      ),
    ),
  ],
);

void main() {
  runApp(const ProviderScope(child: DanielPreview()));
}

class DanielPreview extends StatelessWidget {
  const DanielPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Bwerly Preview',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: previewRouter,
    );
  }
}
