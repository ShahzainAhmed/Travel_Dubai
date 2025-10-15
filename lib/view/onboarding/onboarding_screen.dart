import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/resources/app_assets.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/routes/app_routes.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.background),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 80.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  'Welcome \nto Saudi',
                  style: AppTypography.kExtraBold30
                      .copyWith(color: AppColors.kWhiteColor),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Enjoy your stay in the future \nand invest in shaping it',
                style: AppTypography.kMedium12
                    .copyWith(color: AppColors.kWhiteColor),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Bounce(
                onTap: () => Get.toNamed(AppRoutes.homeScreen),
                child: Container(
                  height: 40.h,
                  width: Get.width * 0.6,
                  decoration: BoxDecoration(
                    color: AppColors.kBlackColor,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      "Get Started",
                      style: AppTypography.kBold14
                          .copyWith(color: AppColors.kWhiteColor),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
