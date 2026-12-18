import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'comments_provider.dart';
import '../profile/profile_provider.dart';

void showComments(BuildContext context, String id) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => CommentsSheet(id: id),
    );

class CommentsSheet extends ConsumerStatefulWidget {
  final String id;
  const CommentsSheet({super.key, required this.id});
  @override
  ConsumerState<CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends ConsumerState<CommentsSheet> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final comments = ref.watch(commentsProvider)[widget.id] ?? [];
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .45,
          child: Column(
            children: [
              Text(
                'Comentarios (${comments.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Expanded(
                child: ListView(
                  children: [
                    for (final c in comments)
                      ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: Text(c.author),
                        subtitle: Text(c.text),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          hintText: 'Escribe un comentario',
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Publicar comentario',
                      icon: const Icon(Icons.send),
                      onPressed: () {
                        if (ref
                            .read(commentsProvider.notifier)
                            .add(
                              widget.id,
                              controller.text,
                              author: ref.read(profileProvider).username,
                            )) {
                          controller.clear();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
