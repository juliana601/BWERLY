import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/user_profile.dart';

final profileProvider = NotifierProvider<ProfileNotifier, UserProfile>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<UserProfile> {
  @override
  UserProfile build() => const UserProfile();
  bool edit(String name, String bio) {
    if (name.trim().isEmpty) return false;
    state = UserProfile(
      username: state.username,
      name: name.trim(),
      bio: bio.trim(),
    );
    return true;
  }
}
