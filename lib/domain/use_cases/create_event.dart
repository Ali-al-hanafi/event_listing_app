import 'dart:io';
import 'package:event_listing/services/image_picker.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

class CreateEvent {
  final EventRepository _eventrepository;
  final ImagePickerService _imagePickerService;

  CreateEvent(this._eventrepository, this._imagePickerService);

  Future<void> execute(Event event, File imageFile) async {
    if (event.name.trim().isEmpty) {
      throw Exception("Event title cannot be empty");
    }
    try {
      final image = await _imagePickerService.compress(imageFile);
      final imageUrl = await _imagePickerService.uploadImage(image);
      final updatedEvent = event.copyWith(
        imageUrl: imageUrl,
        createdAt: DateTime.now().toUtc(),
      );
      await _eventrepository.createEvent(updatedEvent);
    } catch (e) {
      throw Exception("Failed to create event: $e");
    }
  }
}
