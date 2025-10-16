import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/resources/app_colors.dart';
import 'package:travel_saudii/routes/app_routes.dart';

class SwipeCards extends StatelessWidget {
  final VoidCallback onTap;
  final String image;

  const SwipeCards({
    super.key,
    required this.image,
    required this.onTap,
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
              image:
                  DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
            ),
          ),
        ),
      ),
    );
  }
}
