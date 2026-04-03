import 'package:event_listing/domain/entities/user.dart';

abstract class UserRepository {
  CUser? getCurrentUser();
  Future<void> saveUser(CUser user);
  Future<void> signOut();
  Future<void> signInWithEmailAndPassword(String email, String password);
  Future<bool> signUpWithEmailAndPassword(String email, String password);
  Future<void> sendEmailVerification();
  Future<void> resetPassword(String email);
  Future<bool> signInWithGoogle();
  Future<bool> updateName(String name);
  Future<bool> updateEmail(String email);
  Future<bool> updateProfilePicture(String imagePath);
  Future<bool> updatePhoneNumber(String phoneNumber);
  Future<bool> deleteAccount();

  Future<bool> updatePassword(String newPassword, String oldPassword);
}
