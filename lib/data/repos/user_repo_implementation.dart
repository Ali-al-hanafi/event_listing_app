import 'package:event_listing/data/data_sources/user_remote_data_source.dart';
import 'package:event_listing/data/models/user_model.dart';
import 'package:event_listing/domain/entities/user.dart';
import 'package:event_listing/domain/repositories/user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class UserRepoImplementation implements UserRepository {
  final UserRemoteDataSource _remoteDataSource;
  final FirebaseAuth _firebaseAuth;
  UserRepoImplementation(this._remoteDataSource, this._firebaseAuth);

  @override
  CUser? getCurrentUser() {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser != null) {
      return CUser(
        id: currentUser.uid,
        name: currentUser.displayName ?? "",
        email: currentUser.email ?? "",
        phone: currentUser.phoneNumber ?? "",
        gender: 'Male',
        profileImage: currentUser.photoURL ?? "",
      );
    } else {
      return null;
    }
  }

  @override
  Future<void> saveUser(CUser user) async {
    final model = UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      phone: user.phone,
      gender: user.gender,
      profileImage: user.profileImage,
    );
    await _remoteDataSource.createUser(model);
  }

  @override
  Future<bool> signInWithGoogle() async {
    GoogleSignIn googleSignIn = GoogleSignIn.instance;
    final UserCredential credentials;
    bool isSuccess = false;
    if (kIsWeb) {
      GoogleAuthProvider googleProvider = GoogleAuthProvider();

      googleProvider.addScope(
        'https://www.googleapis.com/auth/contacts.readonly',
      );
      googleProvider.setCustomParameters({'login_hint': 'user@example.com'});

      credentials = await FirebaseAuth.instance.signInWithPopup(googleProvider);
    } else {
      googleSignIn.initialize(
        serverClientId:
            "83375071696-pp7sllrb3llsmvbgieke8k8l8uruo3a8.apps.googleusercontent.com",
      );
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      credentials = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
    }
    final firebaseUser = credentials.user;
    if (firebaseUser != null) {
      isSuccess = true;
    } else {
      isSuccess = false;
      throw Exception("Sign In Failed");
    }

    final userEntity = CUser(
      id: firebaseUser.uid,
      name: firebaseUser.displayName ?? '',
      email: firebaseUser.email ?? '',
      profileImage: firebaseUser.photoURL ?? "",
      gender: "Male",
      phone: firebaseUser.phoneNumber ?? "",
    );

    return isSuccess;
  }

  @override
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception("Sign In Failed: ${e.message}");
    }
  }

  @override
  Future<bool> signUpWithEmailAndPassword(String email, String password) async {
    final UserCredential credential;
    try {
      credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception("Sign Up Failed: ${e.message}");
    }
    final firebaseUser = credential.user;
    final CUser userEntity;
    if (firebaseUser != null) {
      userEntity = CUser(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? '',
        email: firebaseUser.email ?? '',
        profileImage: firebaseUser.photoURL ?? "",
        gender: "Male",
        phone: firebaseUser.phoneNumber ?? "",
      );
    }

    return credential.user != null;
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<void> sendEmailVerification() {
    final user = _firebaseAuth.currentUser;
    if (user != null && !user.emailVerified) {
      return user.sendEmailVerification();
    } else {
      throw Exception("No user is signed in or email is already verified.");
    }
  }

  @override
  Future<void> resetPassword(String email) {
    return _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<bool> deleteAccount() async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.delete();
      } on FirebaseAuthException catch (e) {
        throw Exception("Account Deletion Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }

  @override
  Future<bool> updateEmail(String email) async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.verifyBeforeUpdateEmail(email);
        _firebaseAuth.currentUser!.reload();
      } on FirebaseAuthException catch (e) {
        throw Exception("Email Update Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }

  @override
  Future<bool> updateName(String name) async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.updateDisplayName(name);
        _firebaseAuth.currentUser!.reload();
      } on FirebaseAuthException catch (e) {
        throw Exception("Name Update Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }

  @override
  Future<bool> updatePassword(String newPassword, String oldPassword) async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.reauthenticateWithCredential(
          EmailAuthProvider.credential(
            email: _firebaseAuth.currentUser!.email!,
            password: oldPassword,
          ),
        );
        await _firebaseAuth.currentUser!.updatePassword(newPassword);
        await _firebaseAuth.currentUser!.reload();
      } on FirebaseAuthException catch (e) {
        throw Exception("Password Update Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }

  @override
  Future<bool> updatePhoneNumber(String phoneNumber) async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.updatePhoneNumber(
          PhoneAuthProvider.credential(
            verificationId: 'verificationId',
            smsCode: 'smsCode',
          ),
        );
      } on FirebaseAuthException catch (e) {
        throw Exception("Phone Number Update Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }

  @override
  Future<bool> updateProfilePicture(String imagePath) async {
    if (_firebaseAuth.currentUser != null) {
      try {
        await _firebaseAuth.currentUser!.updatePhotoURL(imagePath);
        await _firebaseAuth.currentUser!.reload();
      } on FirebaseAuthException catch (e) {
        throw Exception("Profile Picture Update Failed: ${e.message}");
      }
    } else {
      throw Exception("No user is currently signed in.");
    }
    return true;
  }
}
