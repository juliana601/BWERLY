import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/mock_data.dart';
import '../../models/comment.dart';

final commentsProvider =
    NotifierProvider<CommentsNotifier, Map<String, List<Comment>>>(
      CommentsNotifier.new,
    );

class CommentsNotifier extends Notifier<Map<String, List<Comment>>> {
  @override
  Map<String, List<Comment>> build() => {
    for (final p in MockData.posts)
      p.id: const [
        Comment('@moda_local', '¡Me encanta este look!'),
        Comment('@urban_style', 'Excelente combinación.'),
      ],
  };
  bool add(String id, String text, {String author = '@usuario_bwerly'}) {
    final value = text.trim();
    if (value.isEmpty) return false;
    state = {
      ...state,
      id: List.unmodifiable([...?state[id], Comment(author, value)]),
    };
    return true;
  }
}
