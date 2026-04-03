import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/presentation/home_and_checkout/home_screen.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/login_and_signup/login_screen.dart';
import 'package:event_listing/presentation/login_and_signup/ui_state_controller.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});
  static const String title = "/signup";

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          // user is null after signup (notifier returns null on success)
          if (previous?.value == null &&
              next.value == null &&
              !next.isLoading) {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.info,
              title: "Verify Your Email",
              desc:
                  "A verification link has been sent. Please verify before logging in.",
              btnOkOnPress: () => context.go(LoginScreen.title),
            ).show();
          }
        },
        error: (error, _) {
          if (mounted) {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.error,
              title: "Sign Up Failed",
              desc: error.toString(),
              btnOkOnPress: () {},
            ).show();
          }
        },
      );
    });

    ref.listen(googleSignInProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null && mounted) context.go(HomeScreen.title);
        },
        error: (error, _) {
          if (mounted) {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.error,
              title: "Google Sign In Failed",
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

                Colors.deepPurpleAccent,
                Colors.deepPurple,
                Colors.purpleAccent,
                Colors.purple,
              ],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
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
                      "Create a New Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.03,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: size.height * 0.1),
                    InputField(
                      controller: emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return "Please enter a valid email";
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
                              return "Please enter your password";
                            }
                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            if (!RegExp(
                              r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*]).{6,}$',
                            ).hasMatch(value)) {
                              return "Mix letters, special characters and numbers in password";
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
                            onPressed: () {
                              ref
                                  .read(passwordVisibilityProvider.notifier)
                                  .toggleVisibility();
                            },
                            icon: Icon(
                              visibilityState
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.white70,
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: size.height * 0.04),
                    Consumer(
                      builder: (context, ref, child) {
                        final visibilityState = ref.watch(
                          confirmPasswordVisibilityProvider,
                        );
                        return InputField(
                          controller: confirmController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your password";
                            }
                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            if (!RegExp(
                              r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*]).{6,}$',
                            ).hasMatch(value)) {
                              return "Mix letters, special characters and numbers in password";
                            }
                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                          labelText: 'Confirm Password',
                          prefixIcon: const Icon(
                            Icons.lock,
                            color: Colors.white70,
                          ),
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: visibilityState,
                          suffixIcon: IconButton(
                            onPressed: () {
                              ref
                                  .read(
                                    confirmPasswordVisibilityProvider.notifier,
                                  )
                                  .toggleVisibility();
                            },
                            icon: Icon(
                              visibilityState
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.white70,
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: size.height * 0.06),
                    Consumer(
                      builder: (context, ref, child) {
                        final state = ref.watch(authProvider);

                        if (state.isLoading) {
                          return const CircularProgressIndicator();
                        }

                        return CustomButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await ref
                                  .read(authProvider.notifier)
                                  .signUpWithEmail(
                                    emailController.text.trim(),
                                    passwordController.text.trim(),
                                  );
                            }
                          },
                          text: "Sign Up",
                          textColor: Colors.white,
                          backgroundColor: Colors.deepPurpleAccent,
                        );
                      },
                    ),
                    SizedBox(height: size.height * 0.015),
                    Consumer(
                      builder: (context, ref, child) {
                        final googleState = ref.watch(googleSignInProvider);
                        return googleState.isLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                                onPressed: () async {
                                  try {
                                    final user = await ref
                                        .read(googleSignInProvider.notifier)
                                        .signInWithGoogle();

                                    if (user != null) {
                                      context.go(HomeScreen.title);
                                    } else {
                                      throw Exception(
                                        "Google Sign-In Failed..",
                                      );
                                    }
                                  } catch (e) {
                                    AwesomeDialog(
                                      context: context,
                                      dialogType: DialogType.error,
                                      btnOkColor: Colors.red,
                                      btnOkOnPress: () {},
                                      title: "Google Sign-In Failed",
                                      desc: e.toString(),
                                    ).show();
                                  }
                                },

                                text: "Continue with Google",
                                icon: const Icon(
                                  Icons.g_mobiledata_rounded,
                                  color: Colors.red,
                                ),
                                backgroundColor: Colors.white70,
                                textColor: Colors.black,
                              );
                      },
                    ),
                    SizedBox(height: size.height * 0.03),
                    RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: const TextStyle(color: Colors.white70),
                        children: [
                          TextSpan(
                            text: " Login",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.pop();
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
