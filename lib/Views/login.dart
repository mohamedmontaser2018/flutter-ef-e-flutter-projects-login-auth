import 'package:flutter/material.dart';
import 'package:login_auth/Components/button.dart';
import 'package:login_auth/Components/colors.dart';
import 'package:login_auth/Components/testField.dart';
import 'package:login_auth/JSON/users.dart';
import 'package:login_auth/SQLite/database_helper.dart';
import 'package:login_auth/Views/profile.dart';
import 'package:login_auth/Views/signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //Our Controllers
  //Controller is used to take the value from user and pass it to database
  final userName = TextEditingController();
  final password = TextEditingController();
  bool isChecked = false;
  bool isLoginTrue = false;

  final db = DatabaseHelper();
  //Login Method
  //Take value of textfields to verify whether details are correct or not
  login() async {
    Users? userDetails = await db.getUser(userName.text);
    var res = await db
        .authenticate(Users(userName: userName.text, password: password.text));
    if (res == true) {
      //If result is correct then go to profile page or home
      if (!mounted) return;
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => Profile(profile: userDetails)));
    } else {
      //not authanticate (show error message)
      setState(() {
        isLoginTrue = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: SafeArea(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "LOGIN",
                style: TextStyle(color: primaryColor, fontSize: 40),
              ),
              Image.asset("assets/background.jpg"),
              InputField(
                  hint: "Username",
                  icon: Icons.account_circle,
                  controller: userName),
              InputField(
                hint: "Password",
                icon: Icons.lock,
                controller: password,
                passwordInvisible: true,
              ),
              ListTile(
                horizontalTitleGap: 2,
                title: const Text("Remeber me"),
                leading: Checkbox(
                  activeColor: primaryColor,
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = !isChecked;
                    });
                  },
                ),
              ),
              //Login Button
              Button(
                label: "LOGIN",
                press: () {
                  login();
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Donot have an account?",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpScreen()));
                      },
                      child: const Text("SIGN UP")),
                ],
              ),
              isLoginTrue? Text(
                      "Username or Password is incorrect",
                      style: TextStyle(color: Colors.red.shade900),
                    ): const SizedBox(),
            ],
          )),
        ),
      ),
    );
  }
}
