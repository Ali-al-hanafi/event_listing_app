import '../repositories/user_repository.dart';

class SignInWithEmail {
  final UserRepository _repo;
  SignInWithEmail(this._repo);

  Future<void> call(String email, String password) async {
    await _repo.signInWithEmailAndPassword(email, password);
  }
}

class SignUpWithEmail {
  final UserRepository _repo;
  SignUpWithEmail(this._repo);

  Future<void> call(String email, String password) async {
    await _repo.signUpWithEmailAndPassword(email, password);
    await _repo.sendEmailVerification();
  }
}

class ResetPassword {
  final UserRepository _repo;
  ResetPassword(this._repo);

  Future<void> call(String email) async {
    await _repo.resetPassword(email);
  }
}

class SignOut {
  final UserRepository _repo;
  SignOut(this._repo);

  Future<void> call() async {
    await _repo.signOut();
  }
}

class SignInWithGoogle {
  final UserRepository _repo;
  SignInWithGoogle(this._repo);

  Future<void> call() async {
    await _repo.signInWithGoogle();
  }
}
