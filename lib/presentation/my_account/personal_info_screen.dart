import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/my_account/account_info_providers.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:email_validator/email_validator.dart';

class PersonalInfoScreen extends ConsumerStatefulWidget {
  const PersonalInfoScreen({super.key});
  static const String title = "/personalInfo";

  @override
  ConsumerState<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends ConsumerState<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();

  late final _nameController = TextEditingController();
  late final _emailController = TextEditingController();

  File? _profilePic;
  @override
  void initState() {
    super.initState();
    final currentUser = ref.read(currentUserProvider);
    _nameController.text = currentUser!.displayName ?? "";
    _emailController.text = currentUser.email ?? "";
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(profileImagePickerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          AwesomeDialog(
            context: context,
            btnOkColor: Colors.red,
            dialogType: DialogType.error,
            title: "Image Selection Failed",
            desc:
                "An error occurred while selecting the image. Please try again.",
            btnOkOnPress: () {},
          ).show();
        },
      );
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personal Info"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 1.0,
                child: Consumer(
                  builder: (context, ref, child) {
                    final state = ref.watch(profileImagePickerProvider);
                    return state.when(
                      data: (val) {
                        return Container(
                          decoration: _profilePic != null
                              ? BoxDecoration(
                                  border: Border.all(
                                    color: Colors.deepPurple,
                                    width: 1,
                                  ),
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: FileImage(_profilePic!),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : null,
                          child: Center(
                            child: IconButton.outlined(
                              onPressed: () async {
                                _profilePic = await ref
                                    .read(profileImagePickerProvider.notifier)
                                    .pickProfileImage();
                              },
                              icon: Icon(Icons.camera_alt_outlined),
                            ),
                          ),
                        );
                      },
                      error: (error, stackTrace) {
                        return Container(
                          height: 200,
                          width: 150,
                          decoration: _profilePic != null
                              ? BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: FileImage(_profilePic!),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : null,
                          child: Center(
                            child: IconButton.outlined(
                              onPressed: () async {
                                _profilePic = await ref
                                    .read(profileImagePickerProvider.notifier)
                                    .pickProfileImage();
                              },
                              icon: Icon(
                                Icons.error_rounded,
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        );
                      },
                      loading: () => const CircularProgressIndicator(),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              const Text(
                "Tap the icon to change profile picture",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
              SizedBox(height: 40),
              InputField(
                controller: _nameController,

                labelText: "Name",
                keyboardType: TextInputType.text,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Name cannot be empty";
                  } else if (value.trim().length < 3) {
                    return "Name should contain at least 3 letters";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              InputField(
                controller: _emailController,

                labelText: "Email",
                keyboardType: TextInputType.emailAddress,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                enabled: true,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email section should not be empty";
                  } else if (!EmailValidator.validate(value)) {
                    return "Invalid Email Address";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),

              const SizedBox(height: 80),
              CustomButton(
                onPressed: () async {
                  try {
                    if (_formKey.currentState!.validate()) {
                      final url = await ref
                          .read(imagePickerServiceProviders)
                          .uploadProfileImage(_profilePic!);
                      final isSuccess = await ref
                          .read(userUpdateProvider)
                          .execute(
                            _nameController.text.trim(),
                            url,
                            _emailController.text.trim(),
                          );
                      if (isSuccess) {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.success,
                          title: "Profile Updated",
                          desc: "Your profile has been updated successfully.",
                          btnOkColor: Colors.green,
                          btnOkOnPress: () {},
                        ).show();
                      }
                    }
                  } catch (e) {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.error,
                      title: "Update Failed",
                      desc:
                          "An error occurred while updating your profile. Please try again.",
                      btnOkColor: Colors.redAccent,
                      btnOkOnPress: () {},
                    ).show();
                  }
                },
                backgroundColor: Colors.deepPurple,
                text: "Save",
                borderRadius: 30,
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
