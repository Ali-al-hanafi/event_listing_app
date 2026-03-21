import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_listing/data/models/user_model.dart';

class UserRemoteDataSource {
  final FirebaseFirestore _firebaseFirestore;
  UserRemoteDataSource(this._firebaseFirestore);

  CollectionReference get _userCollection =>
      _firebaseFirestore.collection('users');

  Future<void> createUser(UserModel userModel) async {
    await _userCollection.doc(userModel.id).set(userModel.toFirestore());
  }

  Future<UserModel?> getUserById(String userId) async {
    final doc = await _userCollection.doc(userId).get();
    if (!doc.exists) return null;
    return UserModel.fromMap(doc.data() as Map<String, dynamic>);
  }

  Future<void> updateUser(UserModel userModel) async {
    await _userCollection.doc(userModel.id).update(userModel.toFirestore());
  }

  Stream<UserModel?> watchUser(String userId) {
    return _userCollection.doc(userId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    });
  }
}
