// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/models/card_model.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/routes/app_routes.dart';
import 'package:travel_saudii/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> cards = cardList
        .map((card) => SwipeCards(
              image: card.image,
              category: card.category,
              onTap: () {
                Get.toNamed(AppRoutes.detailScreen, arguments: card);
              },
            ))
        .toList();

    return Scaffold(
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: ClipRect(
              key: ValueKey<String>(cardList[_currentIndex].image),
              child: Stack(
                children: [
                  Transform.scale(
                    scale: 1.3,
                    origin: Offset(0, 0),
                    child: SizedBox(
                      height: Get.height,
                      width: Get.width,
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Image.asset(
                          cardList[_currentIndex].image,
                          fit: BoxFit.cover,
                          width: Get.width,
                          height: Get.height,
                        ),
                      ),
                    ),
                  ),

                  // subtle overlay to mask any tiny residual edges
                  Container(
                    height: Get.height,
                    width: Get.width,
                    color: AppColors.kBlackColor.withOpacity(0.3),
                  ),
                ],
              ),
            ),
          ),

          // Foreground content
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 70.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      cardList[_currentIndex].title,
                      style: AppTypography.kExtraBold22.copyWith(
                        color: AppColors.kWhiteColor,
                        shadows: [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 4,
                            color: AppColors.kBlackColor.withOpacity(0.6),
                          ),
                          Shadow(
                            offset: Offset(-1, -1),
                            blurRadius: 3,
                            color: AppColors.kWhiteColor.withOpacity(0.2),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Flexible(
                child: CardSwiper(
                  backCardOffset: const Offset(0, -40),
                  numberOfCardsDisplayed: cards.length,
                  cardsCount: cards.length,
                  onSwipe: (previousIndex, currentIndex, direction) {
                    if (currentIndex != null &&
                        currentIndex < cardList.length) {
                      setState(() {
                        _currentIndex = currentIndex;
                      });
                    }
                    return true;
                  },
                  cardBuilder: (
                    context,
                    index,
                    horizontalOffsetPercentage,
                    verticalOffsetPercentage,
                  ) {
                    return cards[index];
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
