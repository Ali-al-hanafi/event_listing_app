import 'package:event_listing/domain/entities/event_category.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/entities/event_type.dart';

class Event {
  final String? id;
  final String name;
  final String description;
  final DateTime date;
  final double price;
  final String? imageUrl;
  final DateTime createdAt;
  final String userId;
  final EventType type;
  final EventCategory category;
  final EventLocation location;
  Event({
    required this.name,
    required this.description,
    required this.date,
    required this.price,
    this.imageUrl,
    this.id,
    required this.location,
    required this.createdAt,
    required this.userId,
    required this.type,
    required this.category,
  }) {
    if (type == EventType.free && price > 0) {
      throw ArgumentError('Free events cannot have a price greater than 0');
    }
  }

  Event copyWith({
    String? id,
    EventLocation? location,
    String? name,
    String? description,
    DateTime? date,
    double? price,
    String? imageUrl,
    DateTime? createdAt,
    String? userId,
    EventType? type,
    EventCategory? category,
  }) {
    return Event(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      description: description ?? this.description,
      date: date ?? this.date,
      price: price ?? this.price,
      imageUrl: imageUrl,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      category: category ?? this.category,
    );
  }
}
