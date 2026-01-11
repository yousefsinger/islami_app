import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islami_app/onBording/onbording_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeNAme = 'splash_screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.of(context).pushReplacementNamed(OnbordingScreen.routeNAme);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Image.asset('assets/images/Splash Screen.png',
          width: double.infinity,
          fit: BoxFit.cover,

        )

      ),

    );
  }
}

