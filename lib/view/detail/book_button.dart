// ignore_for_file: deprecated_member_use

import 'package:bounce/bounce.dart' as bounce;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_dubai/resources/app_colors.dart';
import 'package:travel_dubai/resources/app_typography.dart';

class BookButton extends StatelessWidget {
  const BookButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70.h,
      width: Get.width,
      child: bounce.Bounce(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.kBlackColor,
            boxShadow: [
              BoxShadow(
                color: AppColors.kWhiteColor.withOpacity(0.5),
                offset: const Offset(0, 0),
                blurRadius: 10,
              ),
            ],
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: Center(
              child: Text(
            "Book Tickets Now",
            style: AppTypography.kExtraBold16
                .copyWith(color: AppColors.kBackgroundColor),
          )),
        ),
      ),
    );
  }
}
