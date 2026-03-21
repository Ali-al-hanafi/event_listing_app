import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/navbar.dart';
import 'package:event_listing/widgets/pricing_tile.dart';
import 'package:flutter/material.dart';
import 'package:event_listing/widgets/post.dart';
import 'package:go_router/go_router.dart';

class EventDetail extends StatefulWidget {
  const EventDetail({super.key});
  static const String title = "/eventDetail";

  @override
  State<EventDetail> createState() => _EventDetailState();
}

class _EventDetailState extends State<EventDetail> {
  final int _selectedIndex = 0;
  ImageProvider? profilePic;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Post(
                cardElevation: 0.0,
                postWidth: double.infinity,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1771600093613-75193793d0c8?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8',
                ),
                eventTitle: "Event Title ",
                eventLocation: "Event Location ",
                eventTime: "Event Time ",
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: const Color.fromARGB(255, 155, 146, 146),
                    width: 0.2,
                  ),
                ),
                child: ListTile(
                  title: Text("Ali Hassan Abbasi"),
                  subtitle: Text("Event Organizer"),

                  leading: profilePic == null
                      ? CircleAvatar(child: Icon(Icons.person))
                      : CircleAvatar(backgroundImage: profilePic),
                ),
              ),
            ),

            SizedBox(height: size.height * 0.02),
            Navbar(),

            Builder(
              builder: (context) {
                if (_selectedIndex == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: const Text(
                      'Here are the details of the event. This event will cover various topics and provide insights into the subject matter.\n\n'
                      '📅 Date: 25th Dec 2024\n'
                      '⏰ Time: 10:00 AM - 4:00 PM\n'
                      '📍 Venue: Conference Hall A, City Center\n',
                      style: TextStyle(fontSize: 15, height: 1.5),
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: List.generate(
                        3,
                        (index) => const Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: PricingTile(
                            title: "Standard Ticket",
                            description: "Access to all sessions and workshops",
                            price: 999.99,
                          ),
                        ),
                      ),
                    ),
                  );
                }
              },
            ),
            SizedBox(height: size.height * 0.02),
            CustomButton(
              onPressed: () {},
              text: "Book Seat",
              backgroundColor: Colors.deepPurple,
              borderRadius: 30,
            ),
            SizedBox(height: size.height * 0.02),
          ],
        ),
      ),
    );
  }
}
