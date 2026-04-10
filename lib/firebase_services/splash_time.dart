import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_stud_app/auth/login_screen.dart';
import 'package:firebase_stud_app/home_screen/students_list.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class SplashTime {
  void islogin(BuildContext context) {
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if (user != null) {
      Timer(Duration(seconds: 5), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => StudentsList()),
        );
      });
    } else {
      Timer(Duration(seconds: 5), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      });
    }
  }
}
