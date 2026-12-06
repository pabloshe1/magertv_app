import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  // Get.put (bukan lazyPut): controller harus lahir saat route dibuka,
  // karena SplashView tidak me-find controller secara langsung.
  void dependencies() => Get.put(SplashController());
}
