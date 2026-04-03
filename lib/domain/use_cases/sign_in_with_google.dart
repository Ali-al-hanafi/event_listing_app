import 'package:event_listing/domain/repositories/user_repository.dart';

class SignInWithGoogle {
  final UserRepository _userRepository;
  SignInWithGoogle(this._userRepository);

  Future<void> execute() async {
    await _userRepository.signInWithGoogle();
  }
}
