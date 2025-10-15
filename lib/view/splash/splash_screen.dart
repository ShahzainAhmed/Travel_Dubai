// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/resources/app_assets.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/routes/app_routes.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;
  bool _videoEnded = false;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(AppAssets.splashVideo)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(false);

        // Listen for exact video end
        _controller.addListener(() {
          if (!_controller.value.isInitialized || _videoEnded) return;

          if (_controller.value.position >= _controller.value.duration) {
            setState(() {
              _videoEnded = true;
            });
          }
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _controller.value.isInitialized
          ? Stack(
              children: [
                // Video background
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),

                // Apply blur only when video ends
                if (_videoEnded)
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      color: AppColors.kBlackColor.withOpacity(0.5),
                    ),
                  ),

                // Onboarding content appears only after video ends
                if (_videoEnded)
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 80.h),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Center(
                          child: Text(
                            'Welcome to \nDubai',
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
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
