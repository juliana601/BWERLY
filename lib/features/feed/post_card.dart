import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../social/social_provider.dart';
import '../comments/comments_provider.dart';
import '../comments/comments_sheet.dart';

import '../../models/post.dart';
import '../../core/utils/currency_formatter.dart';
import '../product/product_sheet.dart';

class PostCard extends ConsumerWidget {
  final Post post;
  const PostCard({super.key, required this.post});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final social = ref.watch(socialProvider);
    final actions = ref.read(socialProvider.notifier);
    final liked = social.likes.contains(post.id);
    final saved = social.saved.contains(post.id);
    final following = social.following.contains(post.creator);
    final count = ref.watch(commentsProvider)[post.id]?.length ?? 0;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          post.image,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: const Color(0xFFEAD8FF),
            child: const Center(child: Icon(Icons.image_outlined, size: 80)),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black87],
              stops: [0.35, 1],
            ),
          ),
        ),
        Positioned(
          right: 8,
          bottom: 165,
          child: Column(
            children: [
              IconButton(
                onPressed: () {
                  actions.like(post.id);
                },
                icon: Icon(
                  liked ? Icons.favorite : Icons.favorite_border,
                  color: liked ? Colors.pink : Colors.white,
                  size: 32,
                ),
              ),
              Text(
                '${post.likes + (liked ? 1 : 0)}',
                style: const TextStyle(color: Colors.white),
              ),
              IconButton(
                tooltip: 'Comentarios',
                onPressed: () => showComments(context, post.id),
                icon: const Icon(
                  Icons.chat_bubble_outline,
                  color: Colors.white,
                ),
              ),
              Text('$count', style: const TextStyle(color: Colors.white)),
              IconButton(
                onPressed: () {
                  actions.save(post.id);
                },
                icon: Icon(
                  saved ? Icons.bookmark : Icons.bookmark_border,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      post.creator,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
                    ),
                    onPressed: () {
                      actions.follow(post.creator);
                    },
                    child: Text(following ? 'Siguiendo' : 'Seguir'),
                  ),
                ],
              ),
              Text(
                post.description,
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: Image.asset(
                    post.product.image,
                    width: 45,
                    errorBuilder: (_, _, _) => const Icon(Icons.checkroom),
                  ),
                  title: Text(post.product.name),
                  subtitle: Text(formatCOP(post.product.price)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showProductSheet(context, post.product);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
