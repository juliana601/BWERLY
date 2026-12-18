import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/mock_data.dart';
import '../../models/post.dart';
import '../../models/creator.dart';

class SocialState {
  final Set<String> likes, saved, following;
  const SocialState({
    this.likes = const {},
    this.saved = const {},
    this.following = const {},
  });
}

final socialProvider = NotifierProvider<SocialNotifier, SocialState>(
  SocialNotifier.new,
);

class SocialNotifier extends Notifier<SocialState> {
  @override
  SocialState build() => const SocialState();
  Set<String> toggle(Set<String> old, String id) {
    final next = {...old};
    if (!next.add(id)) next.remove(id);
    return Set.unmodifiable(next);
  }

  void like(String id) => state = SocialState(
    likes: toggle(state.likes, id),
    saved: state.saved,
    following: state.following,
  );
  void save(String id) => state = SocialState(
    likes: state.likes,
    saved: toggle(state.saved, id),
    following: state.following,
  );
  void follow(String id) => state = SocialState(
    likes: state.likes,
    saved: state.saved,
    following: toggle(state.following, id),
  );
}

final savedPostsProvider = Provider<List<Post>>((ref) {
  final ids = ref.watch(socialProvider).saved;
  return MockData.posts.where((p) => ids.contains(p.id)).toList();
});
final followingPostsProvider = Provider<List<Post>>((ref) {
  final ids = ref.watch(socialProvider).following;
  return MockData.posts.where((p) => ids.contains(p.creator)).toList();
});
final followedCreatorsProvider = Provider<List<Creator>>((ref) {
  final ids = ref.watch(socialProvider).following;
  return MockData.creators.where((c) => ids.contains(c.handle)).toList();
});
