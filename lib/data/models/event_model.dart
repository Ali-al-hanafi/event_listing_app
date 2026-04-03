// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/entities/event_category.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/entities/event_type.dart';

class EventModel {
  final String? id;
  final String name;
  final String description;
  final DateTime date;
  final double price;
  final String? imageUrl;
  final String userId;
  final Timestamp timestamp;
  final String type;
  final String category;
  final Map<String, dynamic>? location;
  EventModel({
    this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.description,
    required this.date,
    required this.price,
    this.imageUrl,
    required this.userId,
    required this.timestamp,
    required this.location,
  });

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      id: data[doc.id],
      location: data['location'] != null
          ? Map<String, double>.from(data['location'])
          : null,
      name: data['name'],
      description: data['description'],
      date: DateTime.fromMillisecondsSinceEpoch(data['date']),
      price: data['price'],
      imageUrl: data['imageUrl'],
      userId: data['userId'],
      timestamp: data['timestamp'] ?? Timestamp.now(),
      type: data['type'],
      category: data['category'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'name': name,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'price': price,
      'imageUrl': imageUrl,
      'userId': userId,
      'timestamp': timestamp,
      'type': type,
      'category': category,
      'location': location,
    };
  }

  factory EventModel.fromEntity(Event entity) {
    return EventModel(
      name: entity.name,
      description: entity.description,
      userId: entity.userId,
      timestamp: Timestamp.fromDate(entity.createdAt),
      date: entity.date,
      imageUrl: entity.imageUrl,
      price: entity.price,
      type: entity.type.name,
      category: entity.category.name,
      location: {
        'latitude': entity.location.latitude,
        'longitude': entity.location.longitude,
        'address': entity.location.address,
      },
    );
  }

  Event toEntity() {
    return Event(
      type: EventType.values.byName(type),
      category: EventCategory.values.byName(category),
      id: id,
      name: name,
      description: description,
      userId: userId,
      createdAt: timestamp.toDate(),
      date: date,
      imageUrl: imageUrl,
      price: price,
      location: EventLocation(
        latitude: location?['latitude'] ?? 0.0,
        longitude: location?['longitude'] ?? 0.0,
        address: location?['address'] ?? '',
      ),
    );
  }

  EventModel copyWith({
    String? name,
    String? description,
    DateTime? date,
    double? price,
    String? imageUrl,
    String? userId,
    Timestamp? timestamp,
    String? type,
    String? category,
    Map<String, dynamic>? location,
  }) {
    return EventModel(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      date: date ?? this.date,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      category: category ?? this.category,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'price': price,
      'imageUrl': imageUrl,
      'userId': userId,
      'timestamp': timestamp,
      'type': type,
      'category': category,
      'location': location,
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
      price: map['price'] as double,
      imageUrl: map['imageUrl'] as String,
      userId: map['userId'] as String,
      timestamp: map['timestamp'] as Timestamp,
      type: map['type'] as String,
      category: map['category'] as String,
      location: map['location'] != null
          ? Map<String, dynamic>.from(map['location'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory EventModel.fromJson(String source) =>
      EventModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'EventModel(id: $id, name: $name, description: $description, date: $date, price: $price, imageUrl: $imageUrl, userId: $userId, timestamp: $timestamp, type: $type, category: $category)';
  }

  @override
  bool operator ==(covariant EventModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.date == date &&
        other.price == price &&
        other.imageUrl == imageUrl &&
        other.userId == userId &&
        other.timestamp == timestamp &&
        other.type == type &&
        other.category == category &&
        other.location == location;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        date.hashCode ^
        price.hashCode ^
        imageUrl.hashCode ^
        userId.hashCode ^
        timestamp.hashCode ^
        type.hashCode ^
        location.hashCode ^
        category.hashCode;
  }
}
