import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:women_safety/data/models/contact_model.dart'; // Assuming the contact model is in a separate file

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable to store user data
  Rxn<Map<String, dynamic>> currentUser = Rxn<Map<String, dynamic>>();

  // Store the list of contacts
  RxList<Contact> contacts = <Contact>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUser();

    // Listen to auth state changes
    _auth.authStateChanges().listen((User? user) async {
      if (user == null) {
        print('User signed out');
        currentUser.value = null;
        contacts.clear();
      } else {
        print('User signed in');
        await fetchUserFromFirestore(user.uid);
      }
    });
  }

  void _loadCurrentUser() async {
    User? user = _auth.currentUser;
    if (user != null) {
      await fetchUserFromFirestore(user.uid);
    }
  }

  Future<void> signUpUser({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNo,
    required String password,
    required bool isParent,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = userCredential.user!.uid;

      await _firestore.collection("users").doc(uid).set({
        "uid": uid,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNo": phoneNo,
        "isParent": isParent,
        "impContacts": [],
        "lastlogin": DateTime.now(),
        "createdAt": DateTime.now(),
      });

      await fetchUserFromFirestore(uid);
      Get.snackbar("Success", "Account created successfully!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> loginUser({required String email, required String password}) async {
    try {
      final loginCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      String uid = loginCredential.user!.uid;
      await _firestore.collection("users").doc(uid).update({
        "lastlogin": DateTime.now(),
      });

      await fetchUserFromFirestore(uid);
      await _loadUserContacts();
    } catch (e) {
      Get.snackbar("Error", "Login failed: $e");
    }
  }

  Future<void> logoutUser() async {
  try {
    await _auth.signOut(); // Ensure Firebase processes the logout first
    await Future.delayed(Duration(milliseconds: 1000)); // Wait for state update
    currentUser.value = null; // Clear stored user data
    contacts.clear(); // Clear contacts list

    Get.offAllNamed('/login'); // Redirect to login screen
  } catch (e) {
    print("Error during logout: $e");
  }
}

  Future<void> fetchUserFromFirestore(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection("users").doc(uid).get();
      if (doc.exists && doc.data() != null) {
        currentUser.value = Map<String, dynamic>.from(doc.data() as Map);
      } else {
        currentUser.value = null;
      }
    } catch (e) {
      print("Error fetching user: $e");
    }
  }

  Future<void> addContact({
    required String name,
    required String phoneNo,
    required String email,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        String uid = user.uid;

        Map<String, dynamic> contact = {
          "name": name,
          "phoneNo": phoneNo,
          "email": email,
        };

        await _firestore.collection("users").doc(uid).update({
          "impContacts": FieldValue.arrayUnion([contact]),
        });

        contacts.add(Contact(name: name, phoneNo: phoneNo, email: email));
        Get.snackbar("Success", "Contact added successfully!");
      } else {
        Get.snackbar("Error", "User not logged in!");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }

  Future<void> _loadUserContacts() async {
    final user = _auth.currentUser;
    if (user != null) {
      DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(user.uid).get();

      if (userDoc.exists) {
        List<dynamic> contactsList = userDoc['impContacts'] ?? [];
        contacts.value =
            contactsList.map((data) => Contact.fromFirestore(data)).toList();
      }
    }
  }
}
