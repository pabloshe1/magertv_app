import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/middleware/auth_middleware.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthService auth = Get.find<AuthService>();
  final formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final isLoading = false.obs;
  final obscure = true.obs;

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    try {
      await auth.login(email: emailC.text.trim(), password: passC.text);
      final (target, args) = PendingRoute.take();
      Get.snackbar('Berhasil', 'Selamat datang kembali di MagerTV 🎉',
          snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed(target ?? Routes.HOME, arguments: args);
    } on AuthFailure catch (e) {
      Get.snackbar('Gagal masuk', e.message,
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Gagal masuk', 'Periksa koneksi internetmu.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    super.onClose();
  }
}
