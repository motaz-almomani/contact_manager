import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/contact_model.dart';

class ContactFirestoreService {
  final CollectionReference _contactsCollection =
      FirebaseFirestore.instance.collection('contacts');

  // Create
  Future<void> addContact(ContactModel contact) async {
    await _contactsCollection.add(contact.toMap());
  }

  // Read
  Stream<List<ContactModel>> getContacts() {
    return _contactsCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ContactModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Update
  Future<void> updateContact(ContactModel contact) async {
    if (contact.id != null) {
      await _contactsCollection.doc(contact.id).update(contact.toMap());
    }
  }

  // Delete
  Future<void> deleteContact(String id) async {
    await _contactsCollection.doc(id).delete();
  }
}
