import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Stream<QuerySnapshot> streamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
