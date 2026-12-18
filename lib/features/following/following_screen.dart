import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../social/social_provider.dart';

class FollowingScreen extends ConsumerWidget {
  const FollowingScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creators = ref.watch(followedCreatorsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Creadores seguidos')),
      body: creators.isEmpty
          ? const Center(child: Text('Todavía no sigues creadores.'))
          : ListView(
              children: [
                for (final c in creators)
                  ListTile(
                    leading: CircleAvatar(
                      child: ClipOval(
                        child: Image.asset(
                          c.image,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const Icon(Icons.person),
                        ),
                      ),
                    ),
                    title: Text(c.name),
                    subtitle: Text(c.handle),
                    trailing: TextButton(
                      onPressed: () =>
                          ref.read(socialProvider.notifier).follow(c.handle),
                      child: const Text('Dejar de seguir'),
                    ),
                  ),
              ],
            ),
    );
  }
}
