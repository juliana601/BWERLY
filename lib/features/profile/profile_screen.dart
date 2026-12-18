import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/app_navigation.dart';
import '../social/social_provider.dart';
import 'profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final saved = ref.watch(savedPostsProvider);
    final following = ref.watch(followedCreatorsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        actions: const [CartAction()],
      ),
      bottomNavigationBar: const AppNavigation(index: 4),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 48,
                  backgroundImage: AssetImage('assets/images/avatar_nico.jpg'),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profile.name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(profile.username, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Text(profile.bio, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => context.push('/profile/edit'),
                child: const Text('Editar perfil'),
              ),
              ListTile(
                leading: const Icon(Icons.bookmark_border),
                title: const Text('Publicaciones guardadas'),
                trailing: Text('${saved.length}'),
                onTap: () => context.push('/saved'),
              ),
              ListTile(
                leading: const Icon(Icons.people_outline),
                title: const Text('Creadores seguidos'),
                trailing: Text('${following.length}'),
                onTap: () => context.push('/following'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
