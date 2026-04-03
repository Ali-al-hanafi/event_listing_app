import 'dart:io';

import 'package:event_listing/domain/use_cases/updateProfile.dart';
import 'package:event_listing/domain/use_cases/update_password.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileImagePickerProvider =
    AsyncNotifierProvider<ProfileController, void>(() {
      return ProfileController();
    });

class ProfileController extends AsyncNotifier<void> {
  File? profilePic;
  @override
  Future<void> build() async {}
  Future<File?> pickProfileImage() async {
    state = AsyncValue.loading();
    profilePic = null;
    try {
      profilePic = await ref
          .read(imagePickerServiceProviders)
          .pickImageFromGallery();
      state = AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
    return profilePic;
  }
}

final userUpdateProvider = Provider((ref) {
  return UpdateProfile(ref.read(userRepoProvider));
});

final passwordUpdateProvider = Provider((ref) {
  return UpdatePassword(ref.read(userRepoProvider));
});
