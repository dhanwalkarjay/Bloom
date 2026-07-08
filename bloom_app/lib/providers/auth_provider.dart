import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_model.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AppUser?>(
  (ref) => AuthNotifier(),
);

class AuthNotifier extends StateNotifier<AppUser?> {
  AuthNotifier() : super(null);

  void login(AppUser user) {
    // Store the active user locally until backend auth is wired up.
    state = user;
  }

  void logout() {
    // Clear the current user locally.
    state = null;
  }
}
