import 'package:event_listing/domain/entities/user.dart';

abstract class UserRepository {
  CUser? getCurrentUser();
  Future<void> saveUser(CUser user);
  Future<void> signOut();
  Future<bool> signInWithGoogle();
  Future<void> signInWithEmailAndPassword(String email, String password);
  Future<bool> signUpWithEmailAndPassword(String email, String password);
  Future<void> sendEmailVerification();
  Future<void> resetPassword(String email);
}
