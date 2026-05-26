import 'package:cloud_firestore/cloud_firestore.dart';

class User {
  final String uid;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNo;
  final bool isParent;
  final List<Map<String, dynamic>> impContacts; // List of contacts
  final DateTime lastLogin;
  final DateTime createdAt;

  // Constructor
  User({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNo,
    required this.isParent,
    required this.impContacts,
    required this.lastLogin,
    required this.createdAt,
  });

  // Factory method to create a User from Firestore document data
  factory User.fromFirestore(Map<String, dynamic> data) {
    return User(
      uid: data['uid'] ?? '',
      firstName: data['firstName'] ?? '',
      lastName: data['lastName'] ?? '',
      email: data['email'] ?? '',
      phoneNo: data['phoneNo'] ?? '',
      isParent: data['isParent'] ?? false,
      impContacts: List<Map<String, dynamic>>.from(data['impContacts'] ?? []),
      lastLogin: (data['lastlogin'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // Method to convert User to a Firestore-compatible Map
  Map<String, dynamic> toFirestore() {
    return {
      "uid": uid,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phoneNo": phoneNo,
      "isParent": isParent,
      "impContacts": impContacts,
      "lastlogin": lastLogin,
      "createdAt": createdAt,
    };
  }
}
