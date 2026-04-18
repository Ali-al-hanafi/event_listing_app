import 'package:event_listing/domain/entities/event.dart';

abstract class EventRepository {
  Future<(List<Event>, dynamic)> getAllEvents({int limit, dynamic lastDoc});
  Stream<List<Event>> getUserEvents(String userId);
  Future<void> createEvent(Event event);
  Future<void> updateEvent(Event event);
  Future<void> deleteEvent(String eventId);
  Future<Event> getEventById(String eventId);
}
