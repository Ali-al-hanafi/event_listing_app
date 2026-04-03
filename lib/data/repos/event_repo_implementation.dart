import 'package:event_listing/data/data_sources/event_remote_data_source.dart';
import 'package:event_listing/data/models/event_model.dart';
import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/repositories/event_repository.dart';

class EventRepoImplementation implements EventRepository {
  final EventRemoteDataSource _remoteDataSource;

  EventRepoImplementation(this._remoteDataSource);

  @override
  Future<void> createEvent(Event event) async {
    await _remoteDataSource.createEvent(EventModel.fromEntity(event));
  }

  @override
  Future<void> deleteEvent(String eventId) async {
    await _remoteDataSource.deleteEvent(eventId);
  }

  @override
  Stream<List<Event>> getAllEvents({int limit = 20}) {
    return _remoteDataSource.getEvents(limit: limit).map((models) {
      return models.map((model) {
        return model.toEntity();
      }).toList();
    });
  }

  @override
  Stream<List<Event>> getUserEvents(String userId) {
    return _remoteDataSource.getUserEvents(userId).map((models) {
      return models.map((model) {
        return model.toEntity();
      }).toList();
    });
  }

  @override
  Future<void> updateEvent(Event event) async {
    await _remoteDataSource.updateEvent(EventModel.fromEntity(event));
  }
}
