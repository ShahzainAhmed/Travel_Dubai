import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:travel_dubai/resources/app_themes.dart';
import 'package:travel_dubai/routes/app_pages.dart';
import 'package:travel_dubai/routes/app_routes.dart';

void main() {
  runApp(const TravelDubaiApp());
}

class TravelDubaiApp extends StatelessWidget {
  const TravelDubaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Travel Dubai',
          theme: AppThemes.defaultTheme,
          getPages: AppPages.getPages,
          initialRoute: AppRoutes.splashScreen,
        );
      },
    );
  }
}
