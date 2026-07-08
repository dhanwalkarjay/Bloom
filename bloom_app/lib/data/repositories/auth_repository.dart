import 'dart:async';

import '../../models/user_model.dart';
import '../mock/mock_users.dart';

class AuthRepository {
  Future<bool> sendOtp(String phone) async {
    // TODO: replace with real auth integration
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return true;
  }

  Future<AppUser?> verifyOtp(String phone, String otp) async {
    // TODO: replace with real auth integration
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return mockCurrentUser;
  }
}
