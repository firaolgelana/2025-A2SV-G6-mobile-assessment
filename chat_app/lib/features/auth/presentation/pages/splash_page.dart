import 'dart:async';

import 'package:chat_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  final bool isLoggedIn;
  const SplashPage({super.key, required this.isLoggedIn});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      if (widget.isLoggedIn) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Container(
      color: AppColors.blueButtonColor,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: AppColors.blueButtonColor, 
            ),
          ),

          Center(
            child: Image.asset(
              'images/splash_screen.png',
              fit: BoxFit.cover, 
              width: double.infinity,
            ),
          ),
        ],
      ),
    ),
  );
}

}
