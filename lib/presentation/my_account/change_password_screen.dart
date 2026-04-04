import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/my_account/account_info_providers.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});
  static const String title = "/changePassword";
  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    ref.listen(updatePasswordControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (e, st) {
          AwesomeDialog(
            context: context,
            title: "Error",
            desc: "An error occurred while updating the password. $e",
            dialogType: DialogType.error,
            btnOkOnPress: () {},
            btnOkColor: Colors.red,
          ).show();
        },
      );
    });
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change Password"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 40),
              InputField(
                controller: _oldPasswordController,
                labelText: "Old Password",
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Password cannot be empty";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 20),
              InputField(
                controller: _newPasswordController,
                labelText: "New Password",
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Password cannot be empty";
                  } else if (value.trim().length < 6) {
                    return "Minimum length of password should be 6";
                  } else if (!RegExp(r'[A-Z]').hasMatch(value) ||
                      !RegExp(r'[a-z]').hasMatch(value) ||
                      !RegExp(r'[0-9]').hasMatch(value) ||
                      !RegExp(r'[@#!%&*?]').hasMatch(value)) {
                    return "Password should contain upper and lower case letters as well as numbers and special characters";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 20),
              InputField(
                controller: _confirmPasswordController,
                labelText: "Confirm New Password",
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value != _newPasswordController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),
              SizedBox(height: 50),
              Consumer(
                builder: (context, ref, child) {
                  final state = ref.watch(updatePasswordControllerProvider);
                  return state.when(
                    data: (data) {
                      return CustomButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              final isSuccess = await ref
                                  .read(passwordUpdateProvider)
                                  .execute(
                                    _newPasswordController.text.trim(),
                                    _oldPasswordController.text.trim(),
                                  );
                              if (isSuccess) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Password updated successfully",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.deepPurpleAccent,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Failed to update password",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } catch (e) {
                              AwesomeDialog(
                                context: context,
                                title: "Error",
                                desc:
                                    "An error occurred while updating the password.",
                                dialogType: DialogType.error,
                                btnOkOnPress: () {},
                                btnOkColor: Colors.red,
                              ).show();
                            }
                          }
                        },
                        text: "Update Password",
                        backgroundColor: Colors.deepPurple,
                        borderRadius: 30,
                      );
                    },
                    error: (e, st) {
                      return CustomButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              final isSuccess = await ref
                                  .read(passwordUpdateProvider)
                                  .execute(
                                    _newPasswordController.text.trim(),
                                    _oldPasswordController.text.trim(),
                                  );
                              if (isSuccess) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Password updated successfully",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.deepPurpleAccent,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Failed to update password",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } catch (e) {
                              AwesomeDialog(
                                context: context,
                                title: "Error",
                                desc:
                                    "An error occurred while updating the password.",
                                dialogType: DialogType.error,
                                btnOkOnPress: () {},
                                btnOkColor: Colors.red,
                              ).show();
                            }
                          }
                        },
                        text: "Update Password",
                        backgroundColor: Colors.deepPurple,
                        borderRadius: 30,
                      );
                    },
                    loading: () => const LinearProgressIndicator(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
