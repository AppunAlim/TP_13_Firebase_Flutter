import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreController {
  static final CollectionReference _users =
      FirebaseFirestore.instance.collection('users');

  static Stream<QuerySnapshot> streamUsers() {
    return _users.orderBy('createdAt', descending: true).snapshots();
  }

  static Future<void> createUsers(String name, String description) {
    return _users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}