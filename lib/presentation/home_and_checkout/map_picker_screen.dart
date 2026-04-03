import 'package:event_listing/main.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MapPickerScreen extends ConsumerStatefulWidget {
  const MapPickerScreen({super.key});
  static const String title = "/map-picker";

  @override
  ConsumerState<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends ConsumerState<MapPickerScreen> {
  LatLng? selectedLatLng;

  @override
  Widget build(BuildContext context) {
    final locationAsync = ref.watch(locationProvider);

    return locationAsync.when(
      data: (currentLocation) {
        // Initialize selectedLatLng only once
        selectedLatLng ??= currentLocation != null
            ? LatLng(currentLocation.latitude, currentLocation.longitude)
            : LatLng(31.5204, 74.3587);

        return Scaffold(
          appBar: AppBar(title: const Text("Pick Event Location")),
          body: Stack(
            children: [
              FlutterMap(
                options: MapOptions(
                  initialCenter: selectedLatLng!,
                  initialZoom: 14,
                  minZoom: 3,
                  maxZoom: 19,
                  onTap: (tapPosition, point) {
                    setState(() {
                      selectedLatLng = point;
                    });
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://api.mapbox.com/styles/v1/mapbox/streets-v11/tiles/{z}/{x}/{y}@2x?access_token=$mapBoxApiKey",
                    additionalOptions: {
                      'accessToken': mapBoxApiKey,
                      'id': 'mapbox.satellite-streets',
                    },
                    tileProvider: NetworkTileProvider(),
                  ),
                  if (selectedLatLng != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: selectedLatLng!,
                          width: 50,
                          height: 50,
                          child: const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 50,
                          ),
                        ),
                      ],
                    ),
                ],
              ),

              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    if (selectedLatLng != null) {
                      context.pop({
                        'lat': selectedLatLng!.latitude,
                        'lon': selectedLatLng!.longitude,
                      });
                    }
                  },
                  child: const Text(
                    "Confirm Location",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, __) =>
          Scaffold(body: Center(child: Text("Failed to load location"))),
    );
  }
}
