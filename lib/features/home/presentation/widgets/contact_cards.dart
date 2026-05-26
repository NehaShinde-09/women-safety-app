import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/sizes.dart';

class ContactCards extends StatelessWidget {
  const ContactCards({
    super.key,
    required this.dark,
    required this.title,
    required this.icon,
    this.phoneNo,
  });

  final bool dark;
  final String title;
  final String? phoneNo;
  final IconData icon;

  // Define a constant for the fallback phone number
  static const String fallbackPhoneNumber = '9172716439';

  Future<void> _callNumber(String phoneno) async {
    await FlutterPhoneDirectCaller.callNumber(phoneno);
  }

  void _openGoogleMaps(String title) async {
    String locationQuery;
    

    switch (title.toLowerCase()) {
      case 'police':
        locationQuery = Uri.encodeComponent('police+station+near+me');
        break;
      case 'women helpline':
        locationQuery = Uri.encodeComponent('womenhelp+near+me');
        break;
      case 'quick help':
        locationQuery = Uri.encodeComponent('hospitals+near+me');
        break;
      default:
        locationQuery = Uri.encodeComponent('$title station near me');
    }

    print(locationQuery);

    final Uri googleMapsUri = Uri.parse(
        "https://www.google.com/maps/search/$locationQuery");

    try{
      await launchUrl(googleMapsUri);
    } catch(e) {
      Fluttertoast.showToast(msg: "Something went wrong!");
    }
  }

  void _showContactBottomSheet(BuildContext context) {
    final String numberToCall = (phoneNo != null && phoneNo!.isNotEmpty)
        ? phoneNo!
        : fallbackPhoneNumber;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(AppSizes.spaceBtwItems),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              Text(
                numberToCall,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => _callNumber(numberToCall),
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.call, color: Colors.white),
                        SizedBox(width: 8),
                        Text("Call"),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _openGoogleMaps(title);
                    },
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.map, color: Colors.white),
                        SizedBox(width: 8),
                        Text("Find on Map"),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // // Check if phoneNo is null or empty, and use fallback if so
        // final String numberToCall = (phoneNo != null && phoneNo!.isNotEmpty) ? phoneNo! : fallbackPhoneNumber;
        // _callNumber(numberToCall);
        _showContactBottomSheet(context);
      },
      child: Container(
        decoration: BoxDecoration(
            color: dark ? AppColors.darkerGrey : AppColors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                spreadRadius: 2,
              )
            ]),
        padding: EdgeInsets.all(AppSizes.spaceBtwItems),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.grey),
            SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(
              height: AppSizes.sm,
            ),
            if (phoneNo != null) // Only show if not null
              Text(
                phoneNo!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
