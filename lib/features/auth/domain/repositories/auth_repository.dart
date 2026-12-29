import 'package:flutter_conversation/features/user/domain/entities/user.dart';

abstract class AuthRepository  {
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  });

  Future<void> logIn({required String email, required String password});
  Future<void> logOut();
  Stream<User?> watchAuthState();
}
