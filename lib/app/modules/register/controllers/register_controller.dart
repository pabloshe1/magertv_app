import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class RegisterController extends GetxController {
  final AuthService auth = Get.find<AuthService>();
  final formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final confirmC = TextEditingController();
  final isLoading = false.obs;
  final obscure = true.obs;

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    try {
      await auth.register(email: emailC.text.trim(), password: passC.text);
      Get.snackbar('Akun dibuat', 'Selamat menonton di MagerTV 🍿',
          snackPosition: SnackPosition.BOTTOM);
      Get.offAllNamed(Routes.HOME);
    } on AuthFailure catch (e) {
      Get.snackbar('Gagal daftar', e.message,
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Gagal daftar', 'Periksa koneksi internetmu.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    confirmC.dispose();
    super.onClose();
  }
}
