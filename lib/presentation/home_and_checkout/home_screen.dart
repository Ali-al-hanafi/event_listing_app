import 'package:event_listing/main.dart';
import 'package:event_listing/presentation/home_and_checkout/event_detail.dart';
import 'package:event_listing/presentation/home_and_checkout/filters_page.dart';
import 'package:event_listing/presentation/home_and_checkout/add_new_event_screen.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/my_account/my_account_main_page.dart';
import 'package:flutter/material.dart';
import 'package:event_listing/widgets/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({
    super.key,
    this.name = "Ali Hassan Abbasi",
    this.profileImage = const NetworkImage(
      "https://images.unsplash.com/photo-1771600093613-75193793d0c8?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8",
    ),
  });
  static const String title = "/home";
  final String name;
  final ImageProvider? profileImage;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isBarVisible = true;
  int _selectedIndex = 0;
  @override
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final offset = _scrollController.offset;

      if (offset > 50 && _isBarVisible) {
        setState(() => _isBarVisible = false);
      } else if (offset <= 50 && !_isBarVisible) {
        setState(() => _isBarVisible = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final user = ref.read(currentUserProvider);
    if (user == null) {
      return Scaffold(body: Center(child: Text("User not logged in")));
    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actionsPadding: EdgeInsets.only(right: 20),
        toolbarHeight: 70,
        title: Builder(
          builder: (context) {
            if (_selectedIndex == 1) {
              return Text(
                "Create New Event",
                style: TextStyle(color: Colors.white),
              );
            } else if (_selectedIndex == 2) {
              return Text("My Account", style: TextStyle(color: Colors.white));
            } else {
              return Text(
                user.displayName ?? 'user ${user.uid}',
                style: TextStyle(color: Colors.white),
              );
            }
          },
        ),
        actions: _selectedIndex != 2
            ? [
                Consumer(
                  builder: (context, ref, child) {
                    final user = ref.watch(currentUserProvider);
                    ref.watch(authStateProvider);
                    return CircleAvatar(
                      backgroundImage: user?.photoURL != null
                          ? NetworkImage(user!.photoURL!)
                          : null,
                      child: user?.photoURL == null ? Icon(Icons.person) : null,
                    );
                  },
                ),
              ]
            : null,
        backgroundColor: Colors.deepPurple,
      ),

      body: Builder(
        builder: (context) {
          if (_selectedIndex == 0) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: _isBarVisible ? size.height * 0.01 : 0.0),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  height: _isBarVisible ? size.height * 0.15 : 0,
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SearchAnchor.bar(
                              shrinkWrap: true,
                              barHintText: "Search Events",
                              constraints: BoxConstraints(
                                maxWidth: size.width * 0.8,
                                minHeight: size.height * 0.065,
                              ),
                              suggestionsBuilder: (context, controller) => [],
                            ),
                            SizedBox(width: size.width * 0.02),
                            IconButton.filled(
                              onPressed: () {
                                context.push(FiltersPage.title);
                              },
                              icon: const Icon(Icons.filter_alt_outlined),
                            ),
                          ],
                        ),
                        SizedBox(height: size.height * 0.02),
                        Padding(
                          padding: EdgeInsets.only(left: size.width * 0.03),
                          child: Text(
                            "Upcoming Events",
                            style: TextStyle(
                              fontSize: size.height * 0.03,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: _isBarVisible ? size.height * 0.008 : 0),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            context.push(EventDetail.title);
                          },
                          child: Post(
                            postWidth: double.infinity,
                            backgroundImage: NetworkImage(url),
                            eventTitle: "Event Title $index",
                            eventLocation: "Event Location $index",
                            eventTime: "Event Time $index",
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else if (_selectedIndex == 1) {
            return const AddNewEventScreen();
          } else {
            return const MyAccountMainPage();
          }
        },
      ),
      bottomNavigationBar: SizedBox(
        height: 60,
        child: BottomNavigationBar(
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          elevation: 1.0,
          selectedItemColor: Colors.deepPurple,
          currentIndex: _selectedIndex,
          onTap: (value) {
            setState(() {
              _selectedIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              backgroundColor: Colors.white,
              tooltip: "Home",
              label: "Home",
              icon: Icon(Icons.home, semanticLabel: "Home Page"),
            ),
            BottomNavigationBarItem(
              backgroundColor: Colors.white,
              tooltip: "Add New Event",
              label: "New Event",
              icon: Icon(Icons.add, semanticLabel: "Add New Event"),
            ),
            BottomNavigationBarItem(
              tooltip: "Profile",
              backgroundColor: Colors.white,
              label: "Profile",
              icon: Icon(Icons.person_2, semanticLabel: "Profile Page"),
            ),
          ],
        ),
      ),
    );
  }
}
