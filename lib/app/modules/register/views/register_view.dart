import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/gradient_button.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Buat Akun')),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: BrandLogo(size: 64)),
                const SizedBox(height: 16),
                Text('Gabung MagerTV',
                    textAlign: TextAlign.center,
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
                            decoration: const InputDecoration(
                                labelText: 'Sandi (min. 6 karakter)',
                                prefixIcon: Icon(Icons.lock_outline)),
                            validator: Validators.password,
                          )),
                      const SizedBox(height: 16),
                      Obx(() => TextFormField(
                            controller: controller.confirmC,
                            obscureText: controller.obscure.value,
                            decoration: const InputDecoration(
                                labelText: 'Konfirmasi sandi',
                                prefixIcon:
                                    Icon(Icons.lock_outline_rounded)),
                            validator: (v) =>
                                Validators.confirm(v, controller.passC.text),
                          )),
                      const SizedBox(height: 24),
                      Obx(() => GradientButton(
                          label: 'Daftar',
                          icon: Icons.person_add_alt_1_rounded,
                          loading: controller.isLoading.value,
                          onPressed: controller.submit)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Sudah punya akun?'),
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Masuk'),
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
