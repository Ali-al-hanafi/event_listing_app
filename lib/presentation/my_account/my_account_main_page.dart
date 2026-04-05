import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/login_and_signup/auth_gate.dart';
import 'package:event_listing/presentation/my_account/account_options_model.dart';
import 'package:event_listing/presentation/my_account/change_password_screen.dart';
import 'package:event_listing/presentation/my_account/personal_info_screen.dart';
import 'package:event_listing/widgets/options_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MyAccountMainPage extends ConsumerWidget {
  const MyAccountMainPage({super.key});

  final List<AccountOption> options = const [
    AccountOption(
      title: "Personal Info",
      icon: Icons.person_2_outlined,
      path: PersonalInfoScreen.title,
    ),
    AccountOption(
      title: "Change Password",
      icon: Icons.key_outlined,
      path: ChangePasswordScreen.title,
    ),
    AccountOption(title: "My Ticket", icon: Icons.extension_outlined),
    AccountOption(title: "Bookmark", icon: Icons.bookmark_border),
    AccountOption(
      title: "Logout",
      icon: Icons.logout_outlined,
      type: AccountOptionType.destructive,
    ),
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final user = ref.read(currentUserProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.06),
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color.fromARGB(255, 85, 76, 76),
                    width: 0.2,
                  ),
                ),
                child: user == null || user.photoURL == null
                    ? ListTile(
                        minTileHeight: size.height * 0.1,
                        leading: CircleAvatar(child: Icon(Icons.person)),
                        title: Text("User"),
                        subtitle: Text(user!.email!),
                      )
                    : ListTile(
                        minTileHeight: size.height * 0.1,
                        leading: Consumer(
                          builder: (context, ref, child) {
                            final user = ref.watch(currentUserProvider);
                            ref.watch(authStateProvider);
                            return CircleAvatar(
                              backgroundImage: NetworkImage(user!.photoURL!),
                              child: user.photoURL == null
                                  ? Icon(Icons.person)
                                  : null,
                            );
                          },
                        ),
                        title: Text(user.displayName!),
                        subtitle: Text(user.email!),
                      ),
              ),
              SizedBox(height: 40),
              ...options.map((item) {
                return GestureDetector(
                  onTap: () {
                    if (item.type == AccountOptionType.destructive) {
                      showDialog(
                        animationStyle: AnimationStyle(
                          curve: Curves.easeInOut,
                          duration: Duration(milliseconds: 300),
                        ),
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          title: Text("Confirm Logout"),
                          content: Text("Are you sure you want to log out?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                context.pop();
                              },
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () async {
                                await ref.read(authProvider.notifier).signOut();
                                context.pop();
                                context.go(AuthGate.title);
                              },
                              child: Text(
                                "Logout",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      if (item.path != null) {
                        if (item.path!.trim().isNotEmpty) {
                          context.push(item.path!);
                        }
                      } else {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.info,
                          animType: AnimType.bottomSlide,
                          title: "Coming Soon",
                          desc: "This feature is under development.",
                          btnOkOnPress: () {},
                          btnOkColor: Colors.deepPurple,
                        ).show();
                      }
                    }
                  },
                  child: OptionsList(
                    title: item.title,
                    titleColor: item.type == AccountOptionType.destructive
                        ? Colors.red
                        : null,
                    leading: Icon(
                      item.icon,
                      color: item.type == AccountOptionType.destructive
                          ? Colors.red
                          : null,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
