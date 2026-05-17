import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login_auth/Components/button.dart';
import 'package:login_auth/Components/colors.dart';
import 'package:login_auth/JSON/users.dart';
import 'package:login_auth/Views/signup.dart';

class Profile extends StatelessWidget {
  final Users? profile;
  const Profile({Key? key, this.profile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 45.0, horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    _selectImage(context);
                  },
                  child: CircleAvatar(
                    radius: 77,
                    backgroundImage: profile != null && profile!.profileImagePath != null
                        ? FileImage(File(profile!.profileImagePath!))
                        : AssetImage("assets/no_user.jpg") as ImageProvider,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  profile!.fullName ?? "",
                  style: const TextStyle(fontSize: 28, color: primaryColor),
                ),
                Text(
                  profile!.email ?? "",
                  style: const TextStyle(fontSize: 17, color: Colors.grey),
                ),
                Button(
                  label: "SIGN UP",
                  press: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person, size: 30),
                  title: Text(profile!.fullName ?? ""),
                  subtitle: const Text("Full Name"),
                ),
                ListTile(
                  leading: const Icon(Icons.email, size: 30),
                  title: Text(profile!.email ?? ""),
                  subtitle: const Text("Email"),
                ),
                ListTile(
                  leading: const Icon(Icons.account_circle, size: 30),
                  subtitle: Text(profile!.userName),
                  title: const Text("admin"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _selectImage(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await getImage(picker);

    if (pickedFile != null) {
      // You can handle the picked image here, such as saving it to the profile object
       profile?.profileImagePath = pickedFile.path;
      // Then, update the UI by calling setState to rebuild the widget with the new image
      // setState(() {});
    }
  }

  dynamic getImage(ImagePicker picker) => picker.getImage(source: ImageSource.gallery);
}
