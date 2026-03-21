// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/domain/entities/event.dart';

class EventModel {
  final String id;
  final String name;
  final String description;
  final DateTime date;
  final double price;
  final String? imageUrl;
  final String userId;
  final Timestamp timestamp;
  EventModel({
    required this.id,
    required this.name,
    required this.description,
    required this.date,
    required this.price,
    this.imageUrl,
    required this.userId,
    required this.timestamp,
  });

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      id: data[doc.id],
      name: data['name'],
      description: data['description'],
      date: DateTime.fromMillisecondsSinceEpoch(data['date']),
      price: data['price'],
      imageUrl: data['imageUrl'],
      userId: data['userId'],
      timestamp: data['timestamp'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'price': price,
      'imageUrl': imageUrl,
      'userId': userId,
      'timestamp': timestamp,
    };
  }

  factory EventModel.fromEntity(Event entity) {
    return EventModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      userId: entity.userId,
      timestamp: Timestamp.fromDate(entity.createdAt),
      date: entity.date,
      imageUrl: entity.imageUrl,
      price: entity.price,
    );
  }

  Event toEntity() {
    return Event(
      id: id,
      name: name,
      description: description,
      userId: userId,
      createdAt: timestamp.toDate(),
      date: date,
      imageUrl: imageUrl,
      price: price,
    );
  }

  EventModel copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? date,
    double? price,
    String? imageUrl,
    String? userId,
    Timestamp? timestamp,
  }) {
    return EventModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      date: date ?? this.date,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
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
    );
  }

  String toJson() => json.encode(toMap());

  factory EventModel.fromJson(String source) =>
      EventModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'EventModel(id: $id, name: $name, description: $description, date: $date, price: $price, imageUrl: $imageUrl, userId: $userId, timestamp: $timestamp)';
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
        other.timestamp == timestamp;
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
        timestamp.hashCode;
  }
}
