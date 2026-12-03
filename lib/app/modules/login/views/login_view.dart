import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../routes/app_routes.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                Row(
                  children: [
                    const BrandLogo(size: 56),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('MagerTV',
                            style: TextStyle(
                                fontSize: 28, fontWeight: FontWeight.w800)),
                        Text('Nonton dari kasur, catat dari sini',
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Text('Masuk',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 24),
                Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: controller.emailC,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.mail_outline)),
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 16),
                      Obx(() => TextFormField(
                            controller: controller.passC,
                            obscureText: controller.obscure.value,
                            decoration: InputDecoration(
                              labelText: 'Sandi',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(controller.obscure.value
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () => controller.obscure.value =
                                    !controller.obscure.value,
                              ),
                            ),
                            validator: Validators.password,
                            onFieldSubmitted: (_) => controller.submit(),
                          )),
                      const SizedBox(height: 24),
                      Obx(() => GradientButton(
                          label: 'Masuk',
                          icon: Icons.login_rounded,
                          loading: controller.isLoading.value,
                          onPressed: controller.submit)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Belum punya akun?'),
                          TextButton(
                            onPressed: () => Get.toNamed(Routes.REGISTER),
                            child: const Text('Daftar'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
