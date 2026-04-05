import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class ImagePickerService {
  static const int maxSizeInBytes = 2 * 1024 * 1024;
  Future<File?> pickImageFromGallery() async {
    XFile? imageFile;
    ImagePicker imagePicker = ImagePicker();
    imageFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (imageFile == null) {
      return null;
    }
    return await validate(File(imageFile.path));
  }

  Future<File> compress(File file) async {
    if (await file.length() <= 500 * 1024) {
      return file;
    }

    final compressedFile = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      "${file.path}_event.jpg",
      quality: 70,
    );
    if (compressedFile == null) {
      return file;
    }
    return File(compressedFile.path);
  }

  Future<String?> uploadEventImage(File file) async {
    final supabase = Supabase.instance.client;
    final fileName = const Uuid().v4();
    final path = 'uploads/$fileName.jpg';
    try {
      await supabase.storage
          .from('event-images')
          .upload(
            path,
            file,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: false,
            ),
          );
      final url = supabase.storage.from('event-images').getPublicUrl(path);
      return url;
    } catch (e) {
      throw Exception('Image Upload Failed: $e');
    }
  }

  Future<String> uploadProfileImage(File file) async {
    final supabase = Supabase.instance.client;
    final fileName = const Uuid().v4();
    final path = 'profile/$fileName.jpg';

    try {
      final response = await supabase.storage
          .from('event-images')
          .upload(
            path,
            file,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: true, // change this
            ),
          );

      print("Upload response: $response");

      final url = supabase.storage.from('event-images').getPublicUrl(path);

      // VERIFY accessibility
      final res = await http.get(Uri.parse(url));
      print("HTTP status: ${res.statusCode}");

      if (res.statusCode != 200) {
        throw Exception("Uploaded but not accessible");
      }

      return url;
    } catch (e) {
      throw Exception('Image Upload Failed: $e');
    }
  }

  Future<File?> validate(File file) async {
    final size = await file.length();

    if (size > maxSizeInBytes) {
      throw Exception('Image too large. Max allowed is 2MB.');
    }

    final extension = file.path.split('.').last.toLowerCase();
    if (!['jpg', 'jpeg', 'png'].contains(extension)) {
      throw Exception('Invalid image format. Only JPG and PNG are allowed.');
    }
    return file;
  }
}
