import 'dart:async';
import 'package:app/route/route_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () async {
      Navigator.pushNamedAndRemoveUntil(
        Get.context!,
        productsScreen,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart, color: AppColors.whiteColor),
              SizedBox(height: 20),
              Text(
                'Reserved Cart Feature App',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.whiteColor, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
