// import 'dart:html';


import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/features/home/presentation/widgets/appbar.dart';
import 'package:women_safety/features/home/presentation/widgets/emergency_contacts.dart';
import 'package:women_safety/features/home/presentation/widgets/sos_button.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';

import '../smsService.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Position? _currentPosition;
  String? _currentAddress;
  String? _currentCity;
  String? _currentState;
  String? _currentStreet;
  String? _currentPin;
  LocationPermission? permission;

  final SmsService smsService = SmsService();

  void initState(){
    super.initState();
    _getPermission();
    _getCurrentLoaction();
  }




  _getPermission() async => await [Permission.sms].request();
  _isPermissionGranted() async => await Permission.sms.status.isGranted;
  // _sendSms(String phoneNo, String message, {int? simSlot}) async {
  //   await BackgroundSms.sendMessage(
  //     phoneNumber: phoneNo,
  //     message: message,
  //     simSlot: simSlot,
  //   ).then((SmsStatus status) {
  //     if (status == "sent") {
  //       Fluttertoast.showToast(msg: "sent");
  //     } else {
  //       Fluttertoast.showToast(msg: "failed");
  //     }
  //   });
  // }

  _getCurrentLoaction() async {
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      Fluttertoast.showToast(msg: "Location permission denied");
      if (permission == LocationPermission.deniedForever) {
        Fluttertoast.showToast(msg: "Location permission denied forever");
      }
    }
    Geolocator.getCurrentPosition(  // this is where i am trying to get current user position
      desiredAccuracy: LocationAccuracy.high,
      forceAndroidLocationManager: true
    ).then((Position position){   // .then is signifying if position is found
      setState(() {
        _currentPosition = position;  // if the position is found i will store it in the _currentPosition variable
      });
      print("Position: $_currentPosition");   // print the position log
      _getAddressFromLatLon();
    }).catchError((e){
      Fluttertoast.showToast(msg: e.toString());
    });
  }


  _getAddressFromLatLon() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(_currentPosition!.latitude, _currentPosition!.longitude);

      Placemark place = placemarks[0];
      setState(() {
        _currentAddress = "${place.name}, ${place.street}, ${place.locality}, ${place.subAdministrativeArea}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
        _currentCity = "${place.locality}";
        _currentState = "${place.administrativeArea}";
        _currentPin = "${place.postalCode}";
        _currentStreet = "${place.street}";
      });
      print("Current Address: $_currentAddress");
    } catch (e) {
      print(e);
    }
  }


  // Method to send SMS
  void _sendSms() async {
    if (await _isPermissionGranted()) {
      String mssgText = "I need an urgent help this is my current location, https://www.google.com/maps/search/?api=1&query=${_currentPosition!.latitude}%2C${_currentPosition!.longitude}";
      await smsService.sendSmsMessage(mssgText);
    } else {
      Fluttertoast.showToast(msg: "SMS permission not granted.");
    }
  }



  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // home app bar
            UserAppBar(currentCity: _currentCity,
              currentState: _currentState,),

            // sos button
            SosButton(onPressed: _sendSms),

            // Grid view of emergency contacts
            EmergencyContacts(dark: dark)
          ],
        ),
      ),
    );
  }
}
