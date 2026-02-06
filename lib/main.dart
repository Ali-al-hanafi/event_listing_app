import 'package:event_listing/home_and_checkout/event_detail.dart';
import 'package:event_listing/home_and_checkout/filters_page.dart';
import 'package:event_listing/home_and_checkout/home_screen.dart';
import 'package:event_listing/login_and_signup/login_screen.dart';
import 'package:event_listing/login_and_signup/onboarding_screen.dart';
import 'package:event_listing/login_and_signup/signup_screen.dart';
import 'package:event_listing/my_account/change_password_screen.dart';
import 'package:event_listing/my_account/personal_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: EventDetail.title,
            builder: (context, state) => const EventDetail(),
          ),
          GoRoute(
            path: OnboardingScreen.title,
            builder: (context, state) => const OnboardingScreen(),
          ),
          GoRoute(
            path: LoginScreen.title,
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: SignupScreen.title,
            builder: (context, state) => const SignupScreen(),
          ),
          GoRoute(
            path: HomeScreen.title,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: FiltersPage.title,
            builder: (context, state) => const FiltersPage(),
          ),
          GoRoute(
            path: PersonalInfoScreen.title,
            builder: (context, state) => const PersonalInfoScreen(),
          ),
          GoRoute(
            path: ChangePasswordScreen.title,
            builder: (context, state) => const ChangePasswordScreen(),
          ),
        ],
      ),
    );
  }
}
