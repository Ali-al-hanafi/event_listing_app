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
  const MyAccountMainPage({
    super.key,
    this.name = "Ali Hassan Abbasi",
    this.eMail = "ali@gmail.com",
    this.profileImage,
  });
  final String name;
  final String eMail;
  final ImageProvider? profileImage;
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
                child: ListTile(
                  minTileHeight: size.height * 0.1,
                  leading: CircleAvatar(
                    backgroundImage: profileImage,
                    child: profileImage == null ? Icon(Icons.person) : null,
                  ),
                  title: Text(name),
                  subtitle: Text(eMail),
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
                                context.pushReplacement(AuthGate.title);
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
