import 'package:cloud_firestore/cloud_firestore.dart';

class ContactModel {
  final String? id;
  final String name;
  final String phone;
  final String email;
  final String type;
  final DateTime? createdAt;

  ContactModel({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.type,
    this.createdAt,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map, String id) {
    return ContactModel(
      id: id,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      type: map['type'] ?? 'Personal',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'type': type,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
