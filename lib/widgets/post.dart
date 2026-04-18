import 'package:event_listing/domain/entities/event_type.dart';
import 'package:event_listing/widgets/date_card.dart';
import 'package:flutter/material.dart';

class Post extends StatelessWidget {
  const Post({
    super.key,
    this.backgroundImage,
    required this.postWidth,
    this.eventTitle = "Event Title",
    this.eventLocation = "Event Location",
    this.eventTime = "Event Time",
    this.eventTypeOrFee = "Free",
    this.cardElevation = 0.5,
    this.eventMonth = "Jan",
    this.eventDay = "01",
  });

  final ImageProvider? backgroundImage;
  final double postWidth;
  final String eventTypeOrFee;
  final String eventTitle;
  final String eventLocation;
  final String eventTime;
  final String eventMonth;
  final String eventDay;
  final double cardElevation;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: cardElevation,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: postWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (backgroundImage != null)
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: backgroundImage!,
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: DateCard(
                          dateCardHeight: 48,
                          dateCardWidth: 48,
                          day: eventDay,
                          month: eventMonth,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  /// Event info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          eventTitle,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.redAccent,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              eventLocation,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          eventTime,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.blueGrey),
                        ),
                      ],
                    ),
                  ),

                  Column(
                    children: [
                      const Icon(
                        Icons.payments_sharp,
                        color: Colors.deepPurple,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        eventTypeOrFee,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
