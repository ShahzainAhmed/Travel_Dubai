import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/view/home/widgets/swipe_cards.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.person),
        title: const Text('Pick your future.'),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Icon(Icons.notifications),
          ),
        ],
      ),
      body: Flexible(
        child: CardSwiper(
            cardBuilder: (context, index, horizontalOffsetPercentage,
                verticalOffsetPercentage) {
              return cards[index];
            },
            cardsCount: cards.length),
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
