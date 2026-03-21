import 'package:event_listing/data/data_sources/location_remote_data_source.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/repositories/location_repository.dart';
import 'package:geolocator/geolocator.dart';

import 'package:event_listing/data/data_sources/location_remote_data_source.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/repositories/location_repository.dart';
import 'package:geolocator/geolocator.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource remoteDataSource;

  LocationRepositoryImpl(this.remoteDataSource);

  @override
  Future<EventLocation?> getCurrentLocation() async {
    try {
      // 1. Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Could throw or return null
        return null;
      }

      // 2. Request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;

      // 3. Get position
      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
      );

      // 4. Reverse geocode
      final address = await remoteDataSource.reverseGeocode(
        position.latitude,
        position.longitude,
      );

      return EventLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );
    } catch (e) {
      // Log or handle errors
      return null;
    }
  }

  @override
  Future<EventLocation> reverseGeocode(double lat, double lon) async {
    final address = await remoteDataSource.reverseGeocode(lat, lon);
    return EventLocation(latitude: lat, longitude: lon, address: address);
  }
}
