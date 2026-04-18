import 'package:cloud_firestore/cloud_firestore.dart';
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
  Future<(List<Event>, dynamic)> getAllEvents({
    int limit = 20,
    dynamic lastDoc,
  }) async {
    final (models, newLastDoc) = await _remoteDataSource.getEventsPage(
      limit: limit,
      lastDoc: lastDoc,
    );

    final events = models.map((m) => m.toEntity()).toList();

    return (events, newLastDoc); //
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

  @override
  Future<Event> getEventById(String eventId) {
    return _remoteDataSource
        .getEventById(eventId: eventId)
        .then((model) => model.toEntity());
  }
}
