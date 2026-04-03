import 'package:event_listing/domain/repositories/event_repository.dart';

class DeleteEvent {
  final EventRepository _eventRepository;
  DeleteEvent(this._eventRepository);
  Future<void> execute(String eventId, String userId) {
    //TODO: Match eventId and UseId
    return _eventRepository.deleteEvent(eventId);
  }
}
