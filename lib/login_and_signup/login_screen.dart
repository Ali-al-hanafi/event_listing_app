import 'package:event_listing/login_and_signup/signup_screen.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String title = "/login";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final imageUrl = 'images/login.jpg';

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
                  "Login to Your Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.height * 0.05,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: size.height * 0.2),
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
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: size.height * 0.025),
                CustomButton(
                  onPressed: () {},
                  text: "Login",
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
                    text: "Don't have an account? ",
                    style: const TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: const TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.go(SignupScreen.title);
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
