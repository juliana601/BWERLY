import 'package:go_router/go_router.dart';

import '../../features/feed/feed_screen.dart';
import '../../features/cart/cart_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const FeedScreen()),
    GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
  ],
);
