import 'package:event_listing/domain/entities/event_location.dart';

abstract class LocationRepository {
  Future<EventLocation?> getCurrentLocation();
  Future<EventLocation> reverseGeocode(double lat, double lon);
}
