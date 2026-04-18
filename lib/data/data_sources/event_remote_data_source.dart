import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/data/models/event_model.dart';

class EventRemoteDataSource {
  final FirebaseFirestore _firebaseFirestore;
  EventRemoteDataSource(this._firebaseFirestore);
  Future<void> createEvent(EventModel event) async {
    final docRef = _firebaseFirestore.collection('events').doc();

    await docRef.set(event.toFirestore());
  }

  Future<void> updateEvent(EventModel event) async {
    await _firebaseFirestore
        .collection('events')
        .doc(event.id)
        .set(event.toFirestore());
  }

  Future<void> deleteEvent(String eventId) async {
    await _firebaseFirestore.collection('events').doc(eventId).delete();
  }

  Future<(List<EventModel>, dynamic)> getEventsPage({
    int limit = 20,
    DocumentSnapshot? lastDoc,
  }) async {
    Query query = _firebaseFirestore
        .collection('events')
        .orderBy('timestamp', descending: true)
        .limit(limit);

    if (lastDoc != null) {
      query = query.startAfterDocument(lastDoc);
    }

    final snapshot = await query.get();

    print("lastDoc: $lastDoc");
    print("snapshot size: ${snapshot.docs.length}");

    return (
      snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList(),
      snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
    );
  }

  Future<EventModel> getEventById({String? eventId}) async {
    final doc;
    try {
      doc = await _firebaseFirestore.collection('events').doc(eventId).get();
    } catch (e) {
      throw Exception("Error fetching event: $e");
    }

    if (!doc.exists) {
      throw Exception("Event not found");
    }

    return EventModel.fromFirestore(doc);
  }

  Stream<List<EventModel>> getUserEvents(String userId) {
    return _firebaseFirestore
        .collection('events')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return EventModel.fromFirestore(doc);
          }).toList();
        });
  }
}
