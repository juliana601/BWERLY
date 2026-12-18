import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';
import '../../core/routes/app_navigation.dart';
import '../social/social_provider.dart';
import 'post_card.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});
  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  bool following = false;
  @override
  Widget build(BuildContext context) {
    final posts = following
        ? ref.watch(followingPostsProvider)
        : MockData.posts;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bwerly',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Buscar',
            onPressed: () => context.go('/search'),
            icon: const Icon(Icons.search),
          ),
          const CartAction(),
        ],
      ),
      bottomNavigationBar: const AppNavigation(index: 0),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Para ti')),
                    ButtonSegment(value: true, label: Text('Siguiendo')),
                  ],
                  selected: {following},
                  onSelectionChanged: (s) =>
                      setState(() => following = s.first),
                ),
              ),
              Expanded(
                child: posts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Todavía no sigues creadores.'),
                            TextButton(
                              onPressed: () =>
                                  setState(() => following = false),
                              child: const Text('Descubrir creadores'),
                            ),
                          ],
                        ),
                      )
                    : PageView.builder(
                        key: ValueKey(
                          '$following:${posts.map((p) => p.id).join(',')}',
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: posts.length,
                        itemBuilder: (_, i) => PostCard(
                          key: ValueKey(posts[i].id),
                          post: posts[i],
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
