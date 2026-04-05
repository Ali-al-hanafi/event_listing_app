import 'dart:io';

import 'package:event_listing/domain/use_cases/updateProfile.dart';
import 'package:event_listing/domain/use_cases/update_password.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileImagePickerProvider =
    AsyncNotifierProvider<ProfileController, File?>(() {
      return ProfileController();
    });

class ProfileController extends AsyncNotifier<File?> {
  File? _profilePic;
  @override
  Future<File?> build() async {
    state = _profilePic != null
        ? AsyncValue.data(_profilePic)
        : const AsyncValue.data(null);
    return state.value;
  }

  Future<File?> pickProfileImage() async {
    state = AsyncValue.loading();
    _profilePic = null;
    try {
      _profilePic = await ref
          .read(imagePickerServiceProviders)
          .pickImageFromGallery();
      state = AsyncValue.data(_profilePic);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
    return state.value;
  }

  Future<String?> uploadProfileImage() async {
    state = const AsyncValue.loading();
    final String? url;
    try {
      url = await ref
          .read(imagePickerServiceProviders)
          .uploadProfileImage(_profilePic!);
      state = AsyncValue.data(_profilePic);
      if (url != null) {
        return url;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
    return null;
  }
}

final userUpdateUseCaseProvider = Provider((ref) {
  return UpdateProfile(ref.read(userRepoProvider));
});

final passwordUpdateProvider = Provider((ref) {
  return UpdatePassword(ref.read(userRepoProvider));
});

final updateUserDetailsProvider =
    AsyncNotifierProvider<UpdateUserDetails, void>(() => UpdateUserDetails());

class UpdateUserDetails extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<bool> execute(String? name, String? email, String? imageUrl) async {
    state = AsyncValue.loading();
    try {
      await ref.read(userUpdateUseCaseProvider).execute(name, imageUrl, email);
      print(imageUrl);
      state = AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final updatePasswordControllerProvider =
    AsyncNotifierProvider<UpdatePasswordController, void>(
      () => UpdatePasswordController(),
    );

class UpdatePasswordController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<bool> execute(String newPassword, String oldPassword) async {
    state = AsyncValue.loading();
    try {
      final isSuccess = await ref
          .read(passwordUpdateProvider)
          .execute(newPassword, oldPassword);
      state = AsyncValue.data(null);
      return isSuccess;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}
