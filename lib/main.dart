
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:metro_med_grp/presentation/bottom_nav_bar/bottom_nav_screen.dart';
import 'package:metro_med_grp/presentation/drawer_screen/drawer_screen.dart';
import 'package:metro_med_grp/presentation/login_screen/login_screen.dart';
import 'package:metro_med_grp/presentation/tst.dart';

void main() {
  // Get.put<DrawersController>(DrawersController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        title: 'MetroMed',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        // getPages: PageList.pages,
        // initialRoute: AppRoutes.splashScreen,
        home:  LoginScreen(),
      ),
    );
  }
}
