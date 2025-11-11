import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawerControllers extends GetxController{
  final scaffoldKey = GlobalKey<ScaffoldState>();
  RxInt selectedDrawerIndex = 0.obs;
}