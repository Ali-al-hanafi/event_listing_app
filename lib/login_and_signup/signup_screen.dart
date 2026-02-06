import 'package:event_listing/login_and_signup/login_screen.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  static const String title = "/signup";

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirm = true;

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
    final imageUrl = 'images/signup.jpg';
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(20),
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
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
                    fontSize: size.height * 0.05,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: size.height * 0.1),
                InputField(
                  controller: emailController,
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email, color: Colors.white70),
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: size.height * 0.04),
                InputField(
                  controller: passwordController,
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  suffixIcon: IconButton.filled(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.visibility_off,
                      color: Colors.white70,
                    ),
                  ),
                ),

                SizedBox(height: size.height * 0.04),
                InputField(
                  controller: confirmController,
                  validator: (value) {
                    if (value != passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                  labelText: 'Confirm Password',
                  prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  suffixIcon: IconButton.filled(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.visibility_off,
                      color: Colors.white70,
                    ),
                  ),
                ),

                SizedBox(height: size.height * 0.06),
                CustomButton(
                  onPressed: () {},
                  text: "Create Account",
                  backgroundColor: Colors.deepPurple,
                  textColor: Colors.white,
                ),
                SizedBox(height: size.height * 0.015),
                CustomButton(
                  onPressed: () {},
                  text: "Continue with Google",
                  icon: Icon(Icons.g_mobiledata_rounded, color: Colors.red),
                  backgroundColor: Colors.white70,
                  textColor: Colors.black,
                ),
                SizedBox(height: size.height * 0.03),
                RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: const TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Login",
                        style: const TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.go(LoginScreen.title);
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
    );
  }
}
