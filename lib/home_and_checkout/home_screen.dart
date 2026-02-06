import 'package:event_listing/home_and_checkout/event_detail.dart';
import 'package:event_listing/home_and_checkout/filters_page.dart';
import 'package:event_listing/my_account/my_account_main_page.dart';
import 'package:flutter/material.dart';
import 'package:event_listing/widgets/post.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.name = "Ali Hassan Abbasi",
    this.backgroundImage = const AssetImage('images/login.jpg'),
  });
  static const String title = "/";
  final String name;
  final ImageProvider? backgroundImage;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actionsPadding: EdgeInsets.only(right: 20),
          title: Text(_selectedIndex != 2 ? widget.name : "My Account"),
          actions: _selectedIndex != 2
              ? [CircleAvatar(backgroundImage: widget.backgroundImage)]
              : null,
          backgroundColor: Colors.white,
        ),

        body: _selectedIndex == 2
            ? const MyAccountMainPage()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.01),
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
                                  context.go(FiltersPage.title);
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

                  SizedBox(height: size.height * 0.015),
                  Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              context.go(EventDetail.title);
                            },
                            child: Post(
                              postWidth: double.infinity,
                              backgroundImage: AssetImage('images/signup.jpg'),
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
      ),
    );
  }
}
