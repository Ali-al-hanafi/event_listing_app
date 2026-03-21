import 'package:event_listing/domain/entities/event.dart';

abstract class EventRepository {
  Stream<List<Event>> getAllEvents({int limit = 20});
  Stream<List<Event>> getUserEvents(String userId);
  Future<void> createEvent(Event event);
  Future<void> updateEvent(Event event);
  Future<void> deleteEvent(String eventId);
}
