import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/navbar.dart';
import 'package:event_listing/widgets/pricing_tile.dart';
import 'package:flutter/material.dart';
import 'package:event_listing/widgets/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EventDetail extends ConsumerStatefulWidget {
  EventDetail({super.key, required this.eventId});
  static const String title = "/eventDetail";
  String eventId; // This should be passed as a parameter

  @override
  ConsumerState<EventDetail> createState() => _EventDetailState();
}

class _EventDetailState extends ConsumerState<EventDetail> {
  final int _selectedIndex = 0;
  ImageProvider? profilePic;

  @override
  Widget build(BuildContext context) {
    final event = GoRouterState.of(context).extra;
    final eventId = GoRouterState.of(context).pathParameters['id']!;

    final asyncState = ref.watch(getEventsUseCaseProvider);
    ref.read(getEventsUseCaseProvider.notifier).getEventById(eventId);

    asyncState.when(
      data: (val) async {
        return Detail(
          profilePic: NetworkImage(val.first.imageUrl!),
          postImageUrl: val.first.imageUrl!,
          eventTitle: val.first.name,
          eventTime: val.first.date.microsecondsSinceEpoch.toString(),
          eventLocation: val.first.location.address,
        );
      },
      error: (e, st) {
        return Center(child: Text("Error: $e"));
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
    return SizedBox.shrink();
  }
}

class Detail extends StatefulWidget {
  const Detail({
    super.key,
    required this.profilePic,
    required this.postImageUrl,
    required this.eventTitle,
    required this.eventLocation,
    required this.eventTime,
  });
  final ImageProvider? profilePic;
  final String postImageUrl;
  final String eventTitle;
  final String eventLocation;
  final String eventTime;
  final int _selectedIndex = 0;
  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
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
                backgroundImage: NetworkImage(widget.postImageUrl),
                eventTitle: widget.eventTitle,
                eventLocation: widget.eventLocation,
                eventTime: widget.eventTime,
              ),
            ),

            SizedBox(height: size.height * 0.02),
            Navbar(),

            Builder(
              builder: (context) {
                if (widget._selectedIndex == 0) {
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
