import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:my_expenses/home_module/home_screen.dart';
import 'package:my_expenses/main_screen.dart';

import 'splash_service.dart';

import 'package:get/get.dart';
import 'splash_service.dart';
// direct import home screen

class SplashController extends GetxController {
  final SplashService _service = SplashService();

  @override
  void onInit() {
    super.onInit();
    _initApp();
  }

  void _initApp() async {
    await _service.initializeApp();
    await Future.delayed(const Duration(seconds: 4));
    Get.offAll(() => MainScreen()); // direct navigation to Home
  }
}
