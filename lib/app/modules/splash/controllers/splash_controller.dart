import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(milliseconds: 1500), () {
      final auth = Get.find<AuthService>();
      Get.offNamed(auth.isLoggedIn ? Routes.HOME : Routes.LOGIN);
    });
  }
}
