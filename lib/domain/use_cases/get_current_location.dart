import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/repositories/location_repository.dart';

class GetCurrentLocation {
  final LocationRepository repository;

  GetCurrentLocation(this.repository);

  Future<EventLocation?> call() async {
    return await repository.getCurrentLocation();
  }
}
