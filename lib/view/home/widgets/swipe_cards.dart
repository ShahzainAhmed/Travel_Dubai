// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_saudii/resources/app_colors.dart';

class SwipeCards extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String category;

  const SwipeCards({
    super.key,
    required this.image,
    required this.onTap,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Hero(
          tag: image,
          child: Container(
            height: 400.h,
            width: 300.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: AppColors.kBlackColor.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(image, fit: BoxFit.cover),

                  // Subtle gradient overlay at the bottom
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 120.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.4),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Optional category tag
                  // Positioned(
                  //   bottom: 16.h,
                  //   left: 16.w,
                  //   child: Container(
                  //     padding: EdgeInsets.symmetric(
                  //       horizontal: 12.w,
                  //       vertical: 6.h,
                  //     ),
                  //     decoration: BoxDecoration(
                  //       color: Colors.white.withOpacity(0.8),
                  //       borderRadius: BorderRadius.circular(20),
                  //     ),
                  //     child: Text(
                  //       category,
                  //       style: TextStyle(
                  //         fontSize: 14.sp,
                  //         fontWeight: FontWeight.w500,
                  //         color: Colors.black,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
