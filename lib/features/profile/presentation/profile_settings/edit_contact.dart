import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:women_safety/core/common/widgets/custom_appbar.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/core/utils/image_strings.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/features/auth/controller/auth_controller.dart';

class EditContactBook extends StatelessWidget {
  final AuthController authController = Get.find();

  // Text Controllers for capturing input
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Contact Book',
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisSize:
                MainAxisSize.min, // Use min to avoid taking extra space
            children: [
              // contact list view
              Obx(() {
                if (authController.contacts.isEmpty) {
                  return Column(
                    children: [
                      ClipRRect(
                        child: Image(
                            image: AssetImage(AppImages.userNotFound),
                            width: AppHelperFunctions.screenWidth() * 0.7),
                      ),
                      const SizedBox(height: AppSizes.spaceBtwItems),
                      Text("No Contacts available"),
                      const SizedBox(height: AppSizes.spaceBtwSections),
                    ],
                  );
                }

                // ListView to display the contacts
                return ListView.builder(
                  shrinkWrap:
                      true, // Ensures the ListView only takes up as much space as it needs
                  itemCount: authController.contacts.length,
                  itemBuilder: (context, index) {
                    final contact = authController.contacts[index];

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        title: Text(contact.name),
                        subtitle: Text(contact.phoneNo),
                      ),
                    );
                  },
                );
              }),

              // add Contact button
              const SizedBox(height: AppSizes.spaceBtwItems),
              ElevatedButton(
                onPressed: () {
                  _showBottomSheet(context);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.buttonWidth * 0.6),
                  child: Text("Add Contact"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to show bottom sheet
  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          // ✅ Adjust padding dynamically to avoid keyboard overlap
          padding: EdgeInsets.only(
            left: 16.0,
            right: 16.0,
            top: 16.0,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Add Contact"),
                SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Name"),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: phoneController,
                  decoration: InputDecoration(labelText: "Phone Number"),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: "Email"),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final phoneNo = phoneController.text.trim();
                    final email = emailController.text.trim();

                    if (name.isNotEmpty &&
                        phoneNo.isNotEmpty &&
                        email.isNotEmpty) {
                      authController.addContact(
                        name: name,
                        phoneNo: phoneNo,
                        email: email,
                      );
                      Navigator.pop(context);
                      nameController.clear();
                      phoneController.clear();
                      emailController.clear();
                    } else {
                      Get.snackbar("Error", "Please fill all fields.");
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.defaultSpace),
                    child: Text("Save Contact"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
