import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/data/models/event_model.dart';

class EventRemoteDataSource {
  final FirebaseFirestore _firebaseFirestore;
  EventRemoteDataSource(this._firebaseFirestore);
  Future<void> createEvent(EventModel event) async {
    final docRef = _firebaseFirestore.collection('events').doc();

    final eventWithId = event.copyWith(id: docRef.id);

    await docRef.set(eventWithId.toFirestore());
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

  Stream<List<EventModel>> getEvents({int limit = 20}) {
    return _firebaseFirestore
        .collection('events')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return EventModel.fromFirestore(doc);
          }).toList();
        });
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
