import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_saudii/resources/app_colors.dart';

class AppTypography {
  // ----------------------------- Light -----------------------------

  static TextStyle get kLight12 =>
      GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w400);

  static TextStyle get kLight14 =>
      GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w400);

  //----------------------------- Bold -----------------------------

  static TextStyle get kBold12 =>
      GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold14 =>
      GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold16 =>
      GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w600);

  // ----------------------------- Medium -----------------------------

  static TextStyle get kMedium10 =>
      GoogleFonts.poppins(fontSize: 10.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium12 => GoogleFonts.poppins(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.kBlackColor,
        letterSpacing: 0,
      );

  static TextStyle get kMedium54 => TextStyle(
        fontFamily: 'TimesNewRoman',
        fontSize: 54.sp,
        fontWeight: FontWeight.normal,
        color: AppColors.kBlackColor,
        height: 0.9,
      );
}
