// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/models/card_model.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CardModel cardData = Get.arguments as CardModel;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.kTransparentColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_new),
          color: AppColors.kWhiteColor,
          iconSize: 20.sp,
        ),
      ),
      body: Stack(
        children: [
          Hero(
            tag: cardData.image,
            child: Container(
              height: Get.height,
              width: Get.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(cardData.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(
                  padding: EdgeInsets.only(
                      left: 20.w, right: 20.w, top: 10, bottom: 20),
                  height: 170.h,
                  width: Get.width,
                  // color: AppColors.kRedColor,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        AppColors.kBlackColor.withOpacity(0.0),
                        AppColors.kBlackColor.withOpacity(0.9),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        cardData.title,
                        style: AppTypography.kBold32.copyWith(
                            color: AppColors.kWhiteColor, height: 1.0),
                      ),
                      // SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            children: List.generate(
                              5,
                              (index) {
                                if (index < cardData.rating.floor()) {
                                  return Icon(
                                    Icons.star,
                                    color: AppColors.kWhiteColor,
                                    size: 20.r,
                                  );
                                } else if (index == cardData.rating.floor() &&
                                    cardData.rating % 1 >= 0.5) {
                                  return Icon(
                                    Icons.star_half,
                                    color: AppColors.kWhiteColor,
                                    size: 20.r,
                                  );
                                } else {
                                  // Empty star
                                  return Icon(
                                    Icons.star_border,
                                    color: AppColors.kWhiteColor,
                                    size: 20.r,
                                  );
                                }
                              },
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text("${cardData.rating.toString()} ",
                              style: AppTypography.kMedium14
                                  .copyWith(color: AppColors.kWhiteColor)),
                        ],
                      ),
                      // SizedBox(height: 10.h),
                      Text(
                        cardData.description,
                        style: AppTypography.kLight12
                            .copyWith(color: AppColors.kGreyColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
