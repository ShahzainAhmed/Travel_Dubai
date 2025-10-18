// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_dubai/models/card_model.dart';
import 'package:travel_dubai/resources/app_colors.dart';
import 'package:travel_dubai/resources/app_typography.dart';
import 'package:travel_dubai/view/detail/book_button.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool animate = true;

  @override
  Widget build(BuildContext context) {
    final CardModel cardData = Get.arguments as CardModel;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.kTransparentColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: AppColors.kWhiteColor,
          iconSize: 20.sp,
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: Get.height,
            width: Get.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(cardData.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Hero(
              tag: cardData.image,
              child: Container(
                height: Get.height * 0.5,
                width: Get.width * 0.5,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(cardData.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: FadeInUp(
                  animate: animate,
                  delay: const Duration(milliseconds: 200),
                  duration: const Duration(milliseconds: 700),
                  child: Container(
                    padding: EdgeInsets.only(
                        left: 20.w, right: 20.w, top: 10, bottom: 100),
                    height: 200.h,
                    width: Get.width,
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
                        FadeInUp(
                          animate: animate,
                          delay: const Duration(milliseconds: 700),
                          duration: const Duration(milliseconds: 600),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                cardData.title,
                                style: AppTypography.kBold22.copyWith(
                                  color: AppColors.kWhiteColor,
                                  height: 1.0,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: AppColors.kWhiteColor.withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  cardData.category,
                                  style: AppTypography.kMedium12.copyWith(
                                    color: AppColors.kBlackColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Stars
                        FadeInUp(
                          animate: animate,
                          delay: const Duration(milliseconds: 900),
                          duration: const Duration(milliseconds: 600),
                          child: Row(
                            children: [
                              Row(
                                children: List.generate(5, (index) {
                                  if (index < cardData.rating.floor()) {
                                    return Icon(Icons.star,
                                        color: AppColors.kWhiteColor,
                                        size: 20.r);
                                  } else if (index == cardData.rating.floor() &&
                                      cardData.rating % 1 >= 0.5) {
                                    return Icon(Icons.star_half,
                                        color: AppColors.kWhiteColor,
                                        size: 20.r);
                                  } else {
                                    return Icon(Icons.star_border,
                                        color: AppColors.kWhiteColor,
                                        size: 20.r);
                                  }
                                }),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                "${cardData.rating.toString()} ",
                                style: AppTypography.kMedium14
                                    .copyWith(color: AppColors.kWhiteColor),
                              ),
                            ],
                          ),
                        ),

                        // Description
                        FadeInUp(
                          animate: animate,
                          delay: const Duration(milliseconds: 1100),
                          duration: const Duration(milliseconds: 700),
                          child: Padding(
                            padding: EdgeInsets.only(right: 60.w),
                            child: Text(
                              cardData.description,
                              style: AppTypography.kLight12
                                  .copyWith(color: AppColors.kGreyColor),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: FadeInUp(
        animate: animate,
        delay: const Duration(milliseconds: 1300),
        duration: const Duration(milliseconds: 700),
        child: BookButton(),
      ),
    );
  }
}
