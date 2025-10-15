// // ignore_for_file: deprecated_member_use

// import 'dart:ui';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:modern_book_shelf/resources/app_colors.dart';
// import 'package:modern_book_shelf/resources/app_typography.dart';

// class BottomSheetButton extends StatelessWidget {
//   final bool? isPreview;
//   final double? width;
//   final String title;
//   const BottomSheetButton({
//     super.key,
//     required this.title,
//     this.width,
//     this.isPreview = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
//         child: Container(
//           height: isPreview! ? 140.h : 150.h,
//           width: Get.width,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.center,
//               colors: [
//                 AppColors.kBackgroundColor.withOpacity(0.0),
//                 AppColors.kBackgroundColor.withOpacity(0.9),
//               ],
//             ),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.kBlackColor,
//                     fixedSize: Size(width ?? Get.width, 45.h),
//                   ),
//                   onPressed: () {},
//                   child: Text(
//                     title,
//                     style: AppTypography.kBold12
//                         .copyWith(color: AppColors.kBackgroundColor),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
