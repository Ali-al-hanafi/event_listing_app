import 'dart:convert';
import 'package:event_listing/main.dart';
import 'package:http/http.dart' as http;

class LocationRemoteDataSource {
  final http.Client client;

  // In-memory cache
  final Map<String, String> _cache = {};

  DateTime? _lastCall;

  LocationRemoteDataSource({required this.client});

  /// Reverse geocode for any coordinates (current or manual)
  Future<String> reverseGeocode(double lat, double lon) async {
    // Normalize coordinates to avoid floating-point cache misses
    final key = "${lat.toStringAsFixed(4)},${lon.toStringAsFixed(4)}";

    // 1. Return cached value if exists
    if (_cache.containsKey(key)) {
      return _cache[key]!;
    }

    // 2. Rate limiting (1 request per second)
    if (_lastCall != null &&
        DateTime.now().difference(_lastCall!) < const Duration(seconds: 1)) {
      throw Exception("Too many requests");
    }
    _lastCall = DateTime.now();

    // 3. Mapbox reverse geocode URL
    final url =
        "https://api.mapbox.com/geocoding/v5/mapbox.places/$lon,$lat.json?access_token=$mapBoxApiKey";

    try {
      final response = await client.get(
        Uri.parse(url),
        headers: {'User-Agent': 'event_listing_app'},
      );

      if (response.statusCode != 200) {
        throw Exception("Reverse geocoding failed: ${response.statusCode}");
      }

      final data = jsonDecode(response.body);

      // Mapbox returns features array
      if (data['features'] != null && data['features'].isNotEmpty) {
        final address = data['features'][0]['place_name'] ?? "Unknown location";

        // 4. Cache it
        _cache[key] = address;

        return address;
      }

      return "Unknown location";
    } catch (e) {
      // Fallback
      return "Location ($lat, $lon)";
    }
  }
}
