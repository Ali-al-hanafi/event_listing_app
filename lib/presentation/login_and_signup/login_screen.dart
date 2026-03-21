import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/presentation/home_and_checkout/home_screen.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/login_and_signup/resetpassword.dart';
import 'package:event_listing/presentation/login_and_signup/signup_screen.dart';
import 'package:event_listing/presentation/login_and_signup/ui_state_controller.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  static const String title = "/login";

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            context.go(HomeScreen.title);
          }
        },
        error: (error, stackTrace) {
          if (mounted) {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.error,
              title: "Login Failed ",
              desc: error.toString(),
              btnOkOnPress: () {},
              btnOkColor: Colors.red,
            ).show();
          }
        },
      );
    });

    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: const EdgeInsets.all(20),
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.purple,
                Colors.purpleAccent,
                Colors.deepPurple,
                Colors.deepPurpleAccent,
                Colors.purple,
                Colors.purpleAccent,
                Colors.deepPurple,
                Colors.deepPurpleAccent,
              ],
              begin: AlignmentGeometry.topRight,
              end: AlignmentGeometry.bottomLeft,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(15.0),
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: Colors.white70, width: 1.0),
            ),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Login to Your Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.035,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: size.height * 0.2),
                    InputField(
                      controller: emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                      labelText: 'Email',
                      prefixIcon: const Icon(
                        Icons.email,
                        color: Colors.white70,
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: size.height * 0.04),
                    Consumer(
                      builder: (context, ref, child) {
                        final visibilityState = ref.watch(
                          passwordVisibilityProvider,
                        );
                        return InputField(
                          controller: passwordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters long';
                            }
                            return null;
                          },
                          labelText: 'Password',
                          prefixIcon: const Icon(
                            Icons.lock,
                            color: Colors.white70,
                          ),
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: visibilityState,
                          suffixIcon: IconButton(
                            icon: Icon(
                              visibilityState
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.white70,
                            ),
                            onPressed: () {
                              ref
                                  .read(passwordVisibilityProvider.notifier)
                                  .toggleVisibility();
                            },
                          ),
                        );
                      },
                    ),
                    TextButton(
                      onPressed: () {
                        context.push(ResetPasswordScreen.title);
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                    SizedBox(height: size.height * 0.025),
                    Consumer(
                      builder: (context, ref, child) {
                        final authState = ref.watch(authProvider);

                        return authState.isLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    await ref
                                        .read(authProvider.notifier)
                                        .signInWithEmail(
                                          emailController.text.trim(),
                                          passwordController.text.trim(),
                                        );
                                  }
                                },
                                text: "Login",
                                backgroundColor: Colors.deepPurpleAccent,
                              );
                      },
                    ),
                    SizedBox(height: size.height * 0.015),
                    Consumer(
                      builder: (context, ref, child) {
                        return CustomButton(
                          onPressed: () async {
                            try {
                              final user = await ref
                                  .read(googleSignInProvider.notifier)
                                  .signInWithGoogle();
                              if (user != null) {
                                context.go(HomeScreen.title);
                              }
                              if (user == null) {
                                throw Exception("Google Sign In Failed");
                              }
                            } catch (e) {
                              if (mounted) {
                                AwesomeDialog(
                                  context: context,
                                  dialogType: DialogType.error,
                                  title: "Google Sign In Failed",
                                  desc: e.toString(),
                                  btnOkOnPress: () {},
                                  btnOkColor: Colors.red,
                                ).show();
                              }
                            }
                          },
                          text: "Continue with Google",
                          textColor: Colors.black,
                          backgroundColor: Colors.white70,
                          icon: const Icon(
                            Icons.g_mobiledata_rounded,
                            color: Color.fromARGB(255, 233, 4, 4),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: size.height * 0.03),
                    RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: const TextStyle(color: Colors.white70),
                        children: [
                          TextSpan(
                            text: " Sign Up",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.push(SignupScreen.title);
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
