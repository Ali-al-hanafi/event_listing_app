import 'package:event_listing/presentation/home_and_checkout/event_detail.dart';
import 'package:event_listing/presentation/home_and_checkout/filters_page.dart';
import 'package:event_listing/presentation/home_and_checkout/home_screen.dart';
import 'package:event_listing/presentation/home_and_checkout/map_picker_screen.dart';
import 'package:event_listing/presentation/login_and_signup/auth_gate.dart';
import 'package:event_listing/presentation/login_and_signup/login_screen.dart';
import 'package:event_listing/presentation/login_and_signup/onboarding_screen.dart';
import 'package:event_listing/presentation/login_and_signup/resetpassword.dart';
import 'package:event_listing/presentation/login_and_signup/signup_screen.dart';
import 'package:event_listing/presentation/my_account/change_password_screen.dart';
import 'package:event_listing/presentation/my_account/personal_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final mapBoxApiKey =
    'pk.eyJ1IjoiZjIzYmRvY3MxbTAxMDE5IiwiYSI6ImNtbmtndzBjdzB2cHQycXM5cGYweDJwMDQifQ.sholsL3NOYX9UFtuY7DUeQ';
final String url =
    "https://images.unsplash.com/photo-1771600093613-75193793d0c8?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8";
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: 'https://zwdfkuxmhwrmmqqvjfjl.supabase.co',
    anonKey: 'sb_publishable_sXrC-73fLFwDf61uMeaJOA_95A4I05F',
  );
  runApp(ProviderScope(child: const MyApp()));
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
            path: AuthGate.title,
            pageBuilder: (context, state) => buildPage(const AuthGate(), state),
          ),
          GoRoute(
            path: "${EventDetail.title}/:id",
            pageBuilder: (context, state) {
              final id = state.pathParameters['id']!;
              return buildPage(EventDetail(eventId: id), state);
            },
          ),
          GoRoute(
            path: OnboardingScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const OnboardingScreen(), state),
          ),
          GoRoute(
            path: LoginScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const LoginScreen(), state),
          ),
          GoRoute(
            path: SignupScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const SignupScreen(), state),
          ),
          GoRoute(
            path: HomeScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const HomeScreen(), state),
          ),
          GoRoute(
            path: FiltersPage.title,
            pageBuilder: (context, state) =>
                buildPage(const FiltersPage(), state),
          ),
          GoRoute(
            path: PersonalInfoScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const PersonalInfoScreen(), state),
          ),
          GoRoute(
            path: ChangePasswordScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const ChangePasswordScreen(), state),
          ),
          GoRoute(
            path: ResetPasswordScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const ResetPasswordScreen(), state),
          ),
          GoRoute(
            path: MapPickerScreen.title,
            pageBuilder: (context, state) =>
                buildPage(const MapPickerScreen(), state),
          ),
        ],
      ),
    );
  }

  CustomTransitionPage<T> buildPage<T>(Widget child, GoRouterState state) {
    return CustomTransitionPage(
      child: child,
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeInOut)).animate(animation),
          child: child,
        );
      },
    );
  }
}
