import 'package:event_listing/domain/repositories/user_repository.dart';

class UpdatePassword {
  final UserRepository userRepository;
  UpdatePassword(this.userRepository);

  Future<bool> execute(String newPassword, String oldPassword) async {
    try {
      return await userRepository.updatePassword(newPassword, oldPassword);
    } catch (e) {
      throw Exception("Failed to update password: $e");
    }
  }
}
