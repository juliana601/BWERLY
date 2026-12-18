import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'profile_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});
  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late final TextEditingController name, bio;
  @override
  void initState() {
    super.initState();
    final p = ref.read(profileProvider);
    name = TextEditingController(text: p.name);
    bio = TextEditingController(text: p.bio);
  }

  @override
  void dispose() {
    name.dispose();
    bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Editar perfil')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        TextField(
          controller: name,
          maxLength: 60,
          decoration: const InputDecoration(labelText: 'Nombre'),
        ),
        TextField(
          controller: bio,
          maxLength: 200,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'Descripción'),
        ),
        FilledButton(
          onPressed: () {
            if (ref.read(profileProvider.notifier).edit(name.text, bio.text)) {
              context.pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Escribe un nombre válido')),
              );
            }
          },
          child: const Text('Guardar cambios'),
        ),
      ],
    ),
  );
}
