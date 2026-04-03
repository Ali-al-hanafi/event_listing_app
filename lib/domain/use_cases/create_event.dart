import '../entities/event.dart';
import '../repositories/event_repository.dart';

class CreateEvent {
  final EventRepository _eventrepository;

  CreateEvent(this._eventrepository);

  Future<bool> execute(Event event, String imageUrl) async {
    bool isSuccess = false;
    if (event.name.trim().isEmpty) {
      throw Exception("Event title cannot be empty");
    }
    try {
      final updatedEvent = event.copyWith(
        imageUrl: imageUrl,
        createdAt: DateTime.now().toUtc(),
      );
      await _eventrepository.createEvent(updatedEvent);
      isSuccess = true;
    } catch (e) {
      isSuccess = false;
      throw Exception("Failed to create event: $e");
    }
    return isSuccess;
  }
}
