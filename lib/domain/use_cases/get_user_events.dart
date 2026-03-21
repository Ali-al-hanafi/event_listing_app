import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/repositories/event_repository.dart';

class GetUserEvents {
  final EventRepository _eventRepository;
  GetUserEvents(this._eventRepository);
  Stream<List<Event>> execute(String userId) {
    return _eventRepository.getUserEvents(userId);
  }
}
