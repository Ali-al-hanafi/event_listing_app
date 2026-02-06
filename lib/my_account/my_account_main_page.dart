import 'package:event_listing/my_account/account_options_model.dart';
import 'package:event_listing/my_account/change_password_screen.dart';
import 'package:event_listing/my_account/personal_info_screen.dart';
import 'package:event_listing/widgets/options_list.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyAccountMainPage extends StatelessWidget {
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
  Widget build(BuildContext context) {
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
                    if (item.path != null) {
                      if (item.path!.trim().isNotEmpty) {
                        context.go(item.path!);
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
