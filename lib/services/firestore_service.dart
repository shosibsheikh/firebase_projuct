import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance.collection('users');

  // CREATE
  Future<void> addUser(UserModel user) async {
    await _db.add(user.toMap());
  }

  // READ
  Stream<List<UserModel>> getUsers() {
    return _db.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) =>
            UserModel.fromMap(doc.id, doc.data())).toList());
  }

  // UPDATE
  Future<void> updateUser(UserModel user) async {
    await _db.doc(user.id).update(user.toMap());
  }

  // DELETE
  Future<void> deleteUser(String id) async {
    await _db.doc(id).delete();
  }
}
