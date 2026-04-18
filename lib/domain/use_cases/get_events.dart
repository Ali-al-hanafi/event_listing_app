import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/repositories/event_repository.dart';

class GetEvents {
  final EventRepository _repo;
  GetEvents(this._repo);

  Future<(List<Event>, dynamic)> execute({int limit = 20, dynamic lastDoc}) {
    return _repo.getAllEvents(limit: limit, lastDoc: lastDoc);
  }
}
