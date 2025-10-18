import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  // Light
  static TextStyle get kLight12 =>
      GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w400);

  //Medium
  static TextStyle get kMedium12 =>
      GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium14 =>
      GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w500);

  //Bold
  static TextStyle get kBold14 =>
      GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold22 =>
      GoogleFonts.poppins(fontSize: 22.sp, fontWeight: FontWeight.w600);

  // Extra Bold
  static TextStyle get kExtraBold16 =>
      GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w700);

  static TextStyle get kExtraBold24 =>
      GoogleFonts.poppins(fontSize: 24.sp, fontWeight: FontWeight.w700);

  static TextStyle get kExtraBold30 =>
      GoogleFonts.poppins(fontSize: 30.sp, fontWeight: FontWeight.w700);
}
