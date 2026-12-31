import 'package:flutter_conversation/features/user/domain/entities/user.dart';

import '../value_objects/email.dart';

abstract class AuthRepository {
  Future<void> signUp({
    required Email email,
    required String password,
    required String name,
  });

  Future<void> logIn({required Email email, required String password});
  Future<void> logOut();
  Stream<User?> watchAuthState();
}
