// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// import 'package:get_storage/get_storage.dart';
//
// class SplashController extends GetxController {
//   final storage = GetStorage();
//   int? get isRegistered => storage.read('devId');
//   Future<void> initialize() async {
//     await GetStorage.init();
//   }
//
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     navigate();
//     super.onInit();
//   }
//
//   Future<void> navigate() async {
//     await initialize();
//     Future.delayed(Duration(seconds: 3), () {
//       Get.offAllNamed(AppRoutes.registrationScreen);
//     });
//   }
// }