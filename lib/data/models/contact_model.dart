class Contact {
  final String name;
  final String phoneNo;
  final String email;

  Contact({
    required this.name,
    required this.phoneNo,
    required this.email,
  });

  // Convert Firestore document to a Contact object
  factory Contact.fromFirestore(Map<String, dynamic> data) {
    return Contact(
      name: data['name'] ?? '',
      phoneNo: data['phoneNo'] ?? '',
      email: data['email'] ?? '',
    );
  }
}
