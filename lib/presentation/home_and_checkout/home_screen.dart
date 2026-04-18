import 'package:event_listing/domain/entities/event_type.dart';
import 'package:event_listing/presentation/home_and_checkout/event_detail.dart';

import 'package:event_listing/presentation/home_and_checkout/filters_page.dart';
import 'package:event_listing/presentation/home_and_checkout/add_new_event_screen.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/my_account/my_account_main_page.dart';
import 'package:flutter/material.dart';
import 'package:event_listing/widgets/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  static const String title = "/home";

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isBarVisible = true;
  int _selectedIndex = 0;
  List<String> months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        // Near bottom → load more
        ref.read(getEventsUseCaseProvider.notifier).loadMore();
      }
      if (offset > 100 && _isBarVisible) {
        setState(() => _isBarVisible = false);
      } else if (offset <= 100 && !_isBarVisible) {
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
                  duration: const Duration(milliseconds: 100),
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
                            "Upcoming Events: ",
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
                  child: Consumer(
                    builder: (context, ref, child) {
                      final eventsAsync = ref.watch(getEventsUseCaseProvider);

                      return eventsAsync.when(
                        data: (events) {
                          if (events.isEmpty) {
                            return Center(
                              child: Text(
                                "No events found. Try adjusting your filters or check back later.",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          return RefreshIndicator(
                            onRefresh: () {
                              return ref
                                  .read(getEventsUseCaseProvider.notifier)
                                  .refresh();
                            },
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount: events.length + 1,

                              itemBuilder: (context, index) {
                                if (index == events.length) {
                                  // Show loading indicator at the end
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    child: Center(
                                      child:
                                          ref
                                              .watch(getEventsUseCaseProvider)
                                              .isLoading
                                          ? CircularProgressIndicator()
                                          : SizedBox.shrink(),
                                    ),
                                  );
                                }
                                final event = events[index];
                                int hour = event.date.hour;
                                String amPm = hour >= 12 ? 'PM' : 'AM';
                                hour = hour % 12;
                                hour = hour == 0 ? 12 : hour;
                                return GestureDetector(
                                  onTap: () {
                                    // context.push(
                                    //   "${EventDetail.title}/${event.id}",
                                    //   extra: event,
                                    // );
                                  },
                                  child: Post(
                                    postWidth: double.infinity,
                                    backgroundImage: NetworkImage(
                                      event.imageUrl!,
                                    ),
                                    eventTitle: event.name,
                                    eventLocation: event.location.address,
                                    eventDay: event.date.day.toString(),
                                    eventMonth: months[event.date.month - 1],
                                    eventTime:
                                        "${(hour).toString().padLeft(2, '0')}:${event.date.minute.toString().padLeft(2, '0')} $amPm",
                                    eventTypeOrFee: event.type == EventType.free
                                        ? "Free"
                                        : "${event.price.toString()} PKR",
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        loading: () =>
                            Center(child: CircularProgressIndicator()),
                        error: (e, st) =>
                            Center(child: Text("Error loading events $e")),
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
