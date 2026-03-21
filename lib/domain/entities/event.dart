class Event {
  final String id;
  final String name;
  final String description;
  final DateTime date;
  final double price;
  final String? imageUrl;
  final DateTime createdAt;
  final String userId;
  Event({
    required this.id,
    required this.name,
    required this.description,
    required this.date,
    required this.price,
    this.imageUrl,
    required this.createdAt,
    required this.userId,
  });

  Event copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? date,
    double? price,
    String? imageUrl,
    DateTime? createdAt,
    String? userId,
  }) {
    return Event(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      date: date ?? this.date,
      price: price ?? this.price,
      imageUrl: imageUrl,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
    );
  }
}
