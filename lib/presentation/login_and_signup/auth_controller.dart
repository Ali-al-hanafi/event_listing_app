import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/data/data_sources/user_remote_data_source.dart';
import 'package:event_listing/data/repos/user_repo_implementation.dart';
import 'package:event_listing/domain/repositories/user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userRepoProvider = Provider<UserRepository>((ref) {
  final firebaseAuth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  final remoteDataSource = UserRemoteDataSource(firestore);

  return UserRepoImplementation(remoteDataSource, firebaseAuth);
});

final currentUserProvider = Provider<User?>(
  (ref) => FirebaseAuth.instance.currentUser,
);

final authProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);

final googleSignInProvider = AsyncNotifierProvider<GoogleSignInNotifier, User?>(
  GoogleSignInNotifier.new,
);

final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

class GoogleSignInNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    return FirebaseAuth.instance.currentUser;
  }

  Future<User?> signInWithGoogle() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepoProvider);

      await repo.signInWithGoogle();

      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception("Google sign in failed...");
      }

      return user;
    });
    return state.value;
  }
}

class AuthNotifier extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async {
    return FirebaseAuth.instance.currentUser;
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepoProvider);

      await repo.signInWithEmailAndPassword(email, password);

      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception("Authentication failed.");
      }

      await user.reload();

      if (!user.emailVerified) {
        await user.sendEmailVerification();
        await FirebaseAuth.instance.signOut();
        throw Exception("Please verify your email before logging in.");
      }

      return user;
    });
  }

  Future<void> signUpWithEmail(String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepoProvider);

      final success = await repo.signUpWithEmailAndPassword(email, password);

      if (!success) {
        throw Exception("Signup failed.");
      }

      await repo.sendEmailVerification();
      return null;
    });
  }

  Future<void> signOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepoProvider);

      await repo.signOut();

      return null;
    });
  }

  Future<void> resetPassword(String email) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(userRepoProvider);

      await repo.resetPassword(email);
      return null;
    });
  }
}
