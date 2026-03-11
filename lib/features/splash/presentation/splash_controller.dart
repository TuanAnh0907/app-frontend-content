import 'dart:developer';

import 'package:app_doctruyen/core/router/app_router.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    log('SplashScreen is ready, starting navigation timer...', name: 'SplashController');
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // Chờ 2 giây cho thoải mái
    await Future.delayed(const Duration(seconds: 2));

    log('Timer finished. Navigating to HOME: ${AppRoutes.home}', name: 'SplashController');

    // Dùng trực tiếp biến appRouter toàn cục trong app_router.dart để chuyển màn
    // Vì không dùng GetMaterialApp nên Get.context sẽ bị null
    appRouter.go(AppRoutes.home);
  }
}
