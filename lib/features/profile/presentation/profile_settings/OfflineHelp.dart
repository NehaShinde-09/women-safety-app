import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:women_safety/features/home/smsService.dart';
// <-- Replace with your actual path
// import '../../../../data/models/contact_model.dart';
import '../../../home/smsService.dart';

class ImportContactsPage extends StatefulWidget {
  @override
  _ImportContactsPageState createState() => _ImportContactsPageState();
}

class _ImportContactsPageState extends State<ImportContactsPage> {
  List<Contact> _allContacts = [];
  List<Contact> _filteredContacts = [];
  TextEditingController _searchController = TextEditingController();

  final SmsService smsService = SmsService();

  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    _getPermission();
    _getCurrentLocation();
    _fetchContacts();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getPermission() async {
    await [Permission.sms, Permission.contacts, Permission.location].request();
  }

  Future<bool> _isSmsPermissionGranted() async {
    return await Permission.sms.isGranted;
  }

  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(msg: "Location permission denied forever");
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _currentPosition = position;
      });
      print("Current Location: $_currentPosition");
    } catch (e) {
      Fluttertoast.showToast(msg: "Error getting location: $e");
    }
  }

  Future<void> _fetchContacts() async {
    if (await Permission.contacts.isGranted) {
      final contacts =
      await FlutterContacts.getContacts(withProperties: true);
      final filtered =
      contacts.where((c) => c.phones.isNotEmpty).toList();
      setState(() {
        _allContacts = filtered;
        _filteredContacts = filtered;
      });
    } else {
      Fluttertoast.showToast(msg: "Contacts permission not granted");
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredContacts = _allContacts.where((contact) {
        final name = contact.displayName?.toLowerCase() ?? '';
        return name.contains(query);
      }).toList();
    });
  }

  Future<void> _sendSmsToContact(String phoneNumber) async {
    if (_currentPosition == null) {
      Fluttertoast.showToast(msg: "Location not available yet.");
      return;
    }

    if (!await _isSmsPermissionGranted()) {
      Fluttertoast.showToast(msg: "SMS permission not granted.");
      return;
    }

    String msgBody =
        "I need urgent help. Here's my current location: https://www.google.com/maps/search/?api=1&query=${_currentPosition!.latitude}%2C${_currentPosition!.longitude}";

    try {
      await smsService.telephony.sendSms(to: phoneNumber, message: msgBody);
      Fluttertoast.showToast(msg: "Message sent to $phoneNumber");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to send message: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send SMS to Contact")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          Expanded(
            child: _filteredContacts.isEmpty
                ? Center(child: Text("No contacts found"))
                : ListView.builder(
              itemCount: _filteredContacts.length,
              itemBuilder: (context, index) {
                final contact = _filteredContacts[index];
                final phone = contact.phones.isNotEmpty
                    ? contact.phones.first.number
                    : 'No phone';

                return ListTile(
                  title: Text(contact.displayName ?? "No Name"),
                  subtitle: Text(phone),
                  onTap: () => _sendSmsToContact(phone),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
