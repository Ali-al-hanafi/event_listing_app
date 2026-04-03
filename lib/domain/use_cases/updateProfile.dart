import 'package:event_listing/domain/repositories/user_repository.dart';

class UpdateProfile {
  final UserRepository userRepository;

  UpdateProfile(this.userRepository);
  Future<bool> execute(
    String? name,
    String? profileImageUrl,
    String? email,
  ) async {
    try {
      if (name != null && name.isNotEmpty) {
        await userRepository.updateName(name);
      }
      if (email != null && email.isNotEmpty) {
        await userRepository.updateEmail(email);
      }
      if (profileImageUrl != null && profileImageUrl.isNotEmpty) {
        await userRepository.updateProfilePicture(profileImageUrl);
      }
      return true;
    } catch (e) {
      throw Exception("Failed to update profile: $e");
    }
  }
}
