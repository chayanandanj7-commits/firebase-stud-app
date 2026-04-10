import 'package:firebase_stud_app/firebase_services/splash_time.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashTime splashTime = new SplashTime();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashTime.islogin(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Welcome to Student marks app")));
  }
}
