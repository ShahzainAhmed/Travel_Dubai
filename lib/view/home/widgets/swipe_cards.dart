import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:travel_saudii/routes/app_routes.dart';

class SwipeCards extends StatelessWidget {
  final String image;

  const SwipeCards({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => Get.toNamed(AppRoutes.detailScreen),
        child: Container(
          height: 400.h,
          width: 300.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
