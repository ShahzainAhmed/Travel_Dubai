import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_saudii/models/card_model.dart';

class SwipeCards extends StatelessWidget {
  final String image;

  const SwipeCards({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 400.h,
        width: 300.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
