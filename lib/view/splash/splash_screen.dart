

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/resources/app_assets.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(AppRoutes.homeScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.appLogo,
              height: 50.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20.h),
            Text(
              "DIGITAL",
              style: AppTypography.kMedium54.copyWith(
                fontSize: 20,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              "Book Shelf",
              style: AppTypography.kMedium54.copyWith(fontSize: 28),
            ),
          ],
        ),
      ),
    );
  }
}