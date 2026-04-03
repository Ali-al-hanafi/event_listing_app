import 'package:event_listing/presentation/login_and_signup/login_screen.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  static const String title = "/onboarding";
  final imageUrl = 'images/background.jpg';
  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (orientation == Orientation.portrait) {
                  return const OnboardingScreenPortrait();
                } else {
                  return const OnboardingScreenLandscape();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingScreenPortrait extends StatelessWidget {
  const OnboardingScreenPortrait({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          "Welcome to Event Listing App!",
          style: TextStyle(
            color: Colors.white,
            fontSize: size.width * 0.07,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: size.height * 0.05),
        Text(
          "A project by Ali Hassan Abbasi",
          style: TextStyle(
            color: Colors.white,
            fontSize: size.width * 0.04,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: size.height * 0.3),
        Text(
          "Discover Events Around You",
          style: TextStyle(
            color: Colors.white,
            fontSize: size.width * 0.07,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20.0),
        CustomButton(
          onPressed: () {
            context.go(LoginScreen.title);
          },
          text: "Get Started",

          backgroundColor: Colors.deepPurple,
          textColor: Colors.white,
          fontSize: size.width * 0.05,
          borderRadius: 30.0,
        ),
        const SizedBox(height: 20.0),
        Text(
          "By continuing, you agree to our Terms of Service and Privacy Policy.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: size.width * 0.035,
          ),
        ),
        const SizedBox(height: 40.0),
      ],
    );
  }
}

class OnboardingScreenLandscape extends StatelessWidget {
  const OnboardingScreenLandscape({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Positioned(
          top: size.height * 0.2,
          left: size.width * 0.25,
          child: Text(
            "Discover Events Around You",
            style: TextStyle(
              color: Colors.white,
              fontSize: size.width * 0.04,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Positioned(
          top: size.height * 0.35,
          left: size.width * 0.30,

          child: Text(
            "Find and join exciting events happening near you with ease.",
            style: TextStyle(
              color: Colors.white,
              fontSize: size.width * 0.013,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        Positioned(
          bottom: size.height * 0.01,
          left: size.width * 0.075,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 20.0),
              CustomButton(
                onPressed: () {
                  context.push(LoginScreen.title);
                },
                text: "Get Started",
                backgroundColor: Colors.deepPurple,
                textColor: Colors.white,
                fontSize: size.width * 0.015,
                borderRadius: 30.0,
              ),
              const SizedBox(height: 20.0),
              Text(
                "By continuing, you agree to our Terms of Service and Privacy Policy.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: size.width * 0.012,
                ),
              ),
              const SizedBox(height: 20.0),
            ],
          ),
        ),
      ],
    );
  }
}
