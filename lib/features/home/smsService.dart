import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:telephony/telephony.dart';

class SmsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance; // Add FirebaseAuth instance
  final Telephony telephony = Telephony.backgroundInstance;

  Future<void> sendSmsMessage(String msgBody) async {
    // Fetch the current user ID from Firebase Authentication
    User? currentUser  = _auth.currentUser ;

    if (currentUser  != null) {
      String userId = currentUser .uid; // Get the current user's ID
      print("Current User ID: $userId"); // Print the user ID to the console

      // Fetch the user's contacts from Firestore
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(userId).get();

      if (userDoc.exists) {
        List<dynamic> impContacts = userDoc['impContacts'];

        // Print the list of important contacts to the console
        print("Important Contacts: $impContacts");

        if (impContacts.isEmpty) {
          Fluttertoast.showToast(msg: "No important contacts added");
        } else {
          for (var contact in impContacts) {
            String phoneNo = contact['phoneNo'];
            try {
              await telephony.sendSms(to: phoneNo, message: msgBody);
              Fluttertoast.showToast(msg: "SMS sent to $phoneNo");
            } catch (e) {
              Fluttertoast.showToast(msg: "Failed to send SMS to $phoneNo: $e");
            }
          }
        }
      } else {
        Fluttertoast.showToast(msg: "User  not found");
      }
    } else {
      Fluttertoast.showToast(msg: "No user is currently signed in");
    }
  }
}