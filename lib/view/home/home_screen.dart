// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/resources/app_assets.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<String> cardImages = [
    AppAssets.pic1,
    AppAssets.pic2,
    AppAssets.pic3,
    AppAssets.pic4,
    AppAssets.pic5,
  ];

  @override
  Widget build(BuildContext context) {
    List<Widget> cards =
        cardImages.map((image) => SwipeCards(image: image)).toList();

    return Scaffold(
      body: Stack(
        children: [
          // Dynamic background image that changes with swipe
          // place this where your AnimatedSwitcher background is
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: ClipRect(
              key: ValueKey<String>(cardImages[_currentIndex]),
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
                          cardImages[_currentIndex],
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
                    color: Colors.black.withOpacity(0.15),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.person),
                    Text('Pick your future.', style: AppTypography.kMedium16),
                    const Icon(Icons.notifications),
                  ],
                ),
              ),
              Flexible(
                child: CardSwiper(
                  backCardOffset: const Offset(0, -50),
                  numberOfCardsDisplayed: cards.length,
                  cardsCount: cards.length,
                  onSwipe: (previousIndex, currentIndex, direction) {
                    if (currentIndex != null &&
                        currentIndex < cardImages.length) {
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
