import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metro_med_grp/presentation/my_appointments/my_appointments_screen.dart';
import 'package:metro_med_grp/presentation/my_meeting/my_meeting_screen.dart';

class BottomNavController extends GetxController {
  RxInt selectedIndex = 0.obs;
final scaffoldKey = GlobalKey<ScaffoldState>();

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  List<Widget> pages = [MyAppointmentsScreen(),MyMeetingsScreen()];
}
