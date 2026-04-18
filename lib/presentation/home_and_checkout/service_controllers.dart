import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/data/data_sources/event_remote_data_source.dart';
import 'package:event_listing/data/data_sources/location_remote_data_source.dart';
import 'package:event_listing/data/repos/event_repo_implementation.dart';
import 'package:event_listing/data/repos/location_repository_implementation.dart';
import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/repositories/event_repository.dart';
import 'package:event_listing/domain/repositories/location_repository.dart';
import 'package:event_listing/domain/use_cases/create_event.dart';
import 'package:event_listing/domain/use_cases/get_current_location.dart';
import 'package:event_listing/domain/use_cases/get_events.dart';
import 'package:event_listing/services/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final imagePickerServiceProviders = Provider<ImagePickerService>((ref) {
  return ImagePickerService();
});

final eventRemoteDataSourceProvider = Provider<EventRemoteDataSource>((ref) {
  return EventRemoteDataSource(ref.read(firestoreProvider));
});

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return EventRepoImplementation(ref.read(eventRemoteDataSourceProvider));
});

final createEventUseCaseProvider = Provider<CreateEvent>((ref) {
  return CreateEvent(ref.read(eventRepositoryProvider));
});

final eventControllerProvider = AsyncNotifierProvider<EventControllers, void>(
  () {
    return EventControllers();
  },
);

final eventCreator = AsyncNotifierProvider<EventCreator, void>(
  () => EventCreator(),
);

class EventCreator extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}
  Future<bool> createEvent(Event event, String imageUrl) async {
    state = const AsyncValue.loading();
    bool isSuccess;
    try {
      isSuccess = await ref
          .read(createEventUseCaseProvider)
          .execute(event, imageUrl);
      state = AsyncValue.data(null);
    } catch (e, st) {
      isSuccess = false;
      state = AsyncValue.error(e, st);
    }
    return isSuccess;
  }
}

class EventControllers extends AsyncNotifier<void> {
  File? selectedImage;
  @override
  Future<void> build() async {}

  Future<File?> pickImage() async {
    state = const AsyncValue.loading();
    selectedImage = null;
    try {
      final picker = await ref
          .read(imagePickerServiceProviders)
          .pickImageFromGallery();
      state = AsyncValue.data(null);
      if (picker != null) {
        selectedImage = picker;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
    return selectedImage;
  }

  Future<String?> uploadImage() async {
    state = const AsyncValue.loading();
    final String? url;
    try {
      url = await ref
          .read(imagePickerServiceProviders)
          .uploadEventImage(selectedImage!);
      state = AsyncValue.data(null);
      if (url != null) {
        return url;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
    return null;
  }
}

final datePickerProvider = NotifierProvider<DatePickerController, DateTime?>(
  () => DatePickerController(),
);
final timePickerProvider = NotifierProvider<TimePickerController, TimeOfDay?>(
  () => TimePickerController(),
);

class DatePickerController extends Notifier<DateTime?> {
  @override
  DateTime? build() {
    return null;
  }

  void setDateTime(DateTime dateTime) {
    state = dateTime;
  }
}

class TimePickerController extends Notifier<TimeOfDay?> {
  @override
  TimeOfDay? build() {
    return null;
  }

  void setTimeOfDay(TimeOfDay timeOfDay) {
    state = timeOfDay;
  }
}

final locationRemoteDataSourceProvider = Provider(
  (ref) => LocationRemoteDataSource(client: http.Client()),
);

final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl(ref.read(locationRemoteDataSourceProvider));
});

final locationProvider =
    AsyncNotifierProvider<LocationController, EventLocation?>(
      LocationController.new,
    );

class LocationController extends AsyncNotifier<EventLocation?> {
  late final GetCurrentLocation _getCurrentLocation;

  @override
  @override
  Future<EventLocation?> build() async {
    _getCurrentLocation = GetCurrentLocation(
      ref.read(locationRepositoryProvider),
    );

    return null;
  }

  Future<void> fetchLocation() async {
    state = const AsyncLoading();

    try {
      final location = await _getCurrentLocation();
      state = AsyncData(location);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<EventLocation?> setManualLocation(double lat, double lon) async {
    state = const AsyncLoading();
    try {
      final address = await ref
          .read(locationRepositoryProvider)
          .reverseGeocode(lat, lon);

      final newLocation = EventLocation(
        latitude: lat,
        longitude: lon,
        address: address.address,
      );

      state = AsyncData(newLocation);
      return newLocation;
    } catch (e, st) {
      state = AsyncError(e, st);
      return null;
    }
  }
}

class LocationState {
  final bool isLoading;
  final EventLocation? location;
  final String? error;

  LocationState({this.isLoading = false, this.location, this.error});

  LocationState copyWith({
    bool? isLoading,
    EventLocation? location,
    String? error,
  }) {
    return LocationState(
      isLoading: isLoading ?? this.isLoading,
      location: location ?? this.location,
      error: error,
    );
  }
}

final getEventsUseCaseProvider =
    AsyncNotifierProvider<EventRetreiver, List<Event>>(EventRetreiver.new);

class EventRetreiver extends AsyncNotifier<List<Event>> {
  late final GetEvents _getEvents;

  final List<Event> _events = [];
  dynamic _lastDoc;

  bool _hasMore = true;
  bool _loading = false;

  @override
  Future<List<Event>> build() async {
    _getEvents = GetEvents(ref.read(eventRepositoryProvider));

    _events.clear();
    _lastDoc = null;
    _hasMore = true;

    final (events, lastDoc) = await _getEvents.execute(limit: 20);

    _events.addAll(events);
    _lastDoc = lastDoc;

    return _events;
  }

  Future<void> loadMore() async {
    if (_loading || !_hasMore) return;

    _loading = true;

    try {
      final (newEvents, newLastDoc) = await _getEvents.execute(
        limit: 20,
        lastDoc: _lastDoc,
      );

      if (newEvents.isEmpty) {
        _hasMore = false;
      } else {
        final existingIds = _events.map((e) => e.id).toSet();

        _events.addAll(newEvents.where((e) => !existingIds.contains(e.id)));

        _lastDoc = newLastDoc;
      }

      state = AsyncData(List.unmodifiable(_events));
    } finally {
      _loading = false;
    }
  }

  Future<void> refresh() async {
    _events.clear();
    _lastDoc = null;
    _hasMore = true;

    state = const AsyncLoading();

    try {
      final (events, lastDoc) = await _getEvents.execute(limit: 20);

      _events.addAll(events);
      _lastDoc = lastDoc;

      state = AsyncData(List.unmodifiable(_events));
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> retry() async {
    await refresh();
  }

  Future<void> getEventById(String eventId) async {
    state = const AsyncLoading();
    try {
      final event = await ref
          .read(eventRepositoryProvider)
          .getEventById(eventId);
      state = AsyncData([event]);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

final tabControllerProvider = NotifierProvider<TabController, int>(
  () => TabController(),
);

class TabController extends Notifier<int> {
  void incrementSelectedIndex() {
    state++;
  }

  void decrementSelectedIndex() {
    state--;
  }

  @override
  int build() {
    return 0;
  }
}
