import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});
  static const String title = "/resetpassword";
  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> sendResetEmail() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      if (emailController.text.trim().isEmpty) {
        throw Exception("Please enter your email");
      }
      if (!RegExp(
        r'^[^@]+@[^@]+\.[^@]+',
      ).hasMatch(emailController.text.trim())) {
        throw Exception("Please enter a valid email");
      }

      await ref
          .read(authProvider.notifier)
          .resetPassword(emailController.text.trim());
      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.scale,
        title: "Email Sent",
        desc:
            "A password reset link has been sent to your email. Please check your inbox.",
        btnOkOnPress: () {},
      ).show();
    } on FirebaseAuthException catch (e) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.scale,
        title: "Error",
        desc: e.message ?? "Something went wrong",
        btnOkOnPress: () {},
      ).show();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Enter your email to receive a password reset link",
                style: TextStyle(fontSize: size.height * 0.025),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: size.height * 0.03),
              InputField(
                controller: emailController,
                labelText: "Email",
                inputTextColor: Colors.black,
                labelTextColor: Colors.deepPurple,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return "Please enter a valid email";
                  }
                  return null;
                },
              ),
              SizedBox(height: size.height * 0.1),
              CustomButton(onPressed: sendResetEmail, text: "Send Reset Link"),
            ],
          ),
        ),
      ),
    );
  }
}
