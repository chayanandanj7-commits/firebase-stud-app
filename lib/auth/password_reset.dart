import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_stud_app/utils/utils.dart';
import 'package:firebase_stud_app/widgets/rounded_button.dart';
import 'package:flutter/material.dart';

class PasswordReset extends StatefulWidget {
  const PasswordReset({super.key});

  @override
  State<PasswordReset> createState() => _PasswordResetState();
}

class _PasswordResetState extends State<PasswordReset> {
  bool loading = false;
  TextEditingController email = TextEditingController();
  final auth = FirebaseAuth.instance;
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 32, 25),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 52, 32, 25),
        title: Text(
          "Reset your password ",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text(
                "Please enter your Email :",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 20),

              TextFormField(
                style: TextStyle(color: Colors.white),
                controller: email,
                validator: (value) {
                  if (value!.isEmpty) {
                    return " please Enter your  Email";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 52, 32, 25),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 20),
              RoundedButton(
                loading: loading,
                onTap: () {
                  if (_formkey.currentState!.validate()) {
                    setState(() {
                      loading = true;
                    });
                    auth
                        .sendPasswordResetEmail(email: email.text)
                        .then((onValue) {
                          Utils().tostmessage(
                            "Password reset Link is successfully sent to your mail please check",
                            true,
                          );
                          setState(() {
                            loading = false;
                          });
                          Navigator.pop(context);
                        })
                        .onError((error, stackTrace) {
                          Utils().tostmessage(error.toString(), false);
                          setState(() {
                            loading = false;
                          });
                        });
                  }
                },
                title: "Send Link to your Email",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
