import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/resources/app_typography.dart';
import 'package:travel_saudii/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 70.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.person),
                Text(
                  'Pick your future.',
                  style: AppTypography.kMedium16,
                ),
                Icon(Icons.notifications),
              ],
            ),
          ),
          Flexible(
            child: CardSwiper(
              cardsCount: cards.length,
              cardBuilder: (context, index, horizontalOffsetPercentage,
                  verticalOffsetPercentage) {
                return cards[index];
              },
            ),
          ),
        ],
      ),
    );
  }
}

List cards = [
  SwipeCards(color: AppColors.kRedColor),
  SwipeCards(color: AppColors.kBlueColor),
  SwipeCards(color: AppColors.kOrangeColor),
  SwipeCards(color: AppColors.kGenreColor7),
];
