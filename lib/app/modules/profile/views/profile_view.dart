import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/theme_service.dart';
import '../../../core/theme/app_theme.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  /// Mandiri: kalau binding belum/tidak注册, view membuat controller sendiri.
  ProfileController get controller => Get.isRegistered<ProfileController>()
      ? Get.find<ProfileController>()
      : Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Obx(() {
            final items = controller.items;
            final avg = items.isEmpty
                ? 0.0
                : items.map((e) => e.myRating).reduce((a, b) => a + b) /
                    items.length;
            final noted = items.where((e) => e.note.isNotEmpty).length;
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: AppColors.gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.primary.withValues(alpha: .35),
                      blurRadius: 18,
                      offset: const Offset(0, 8)),
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: Colors.white24,
                    child: const Icon(Icons.person_rounded,
                        color: Colors.white, size: 36),
                  ),
                  const SizedBox(height: 10),
                  Text(controller.auth.userEmail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16)),
                  const Text('Akun MagerTV',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _stat('${items.length}', 'Simpanan'),
                      _stat(avg.toStringAsFixed(1), 'Rata-rata ★'),
                      _stat('$noted', 'Catatan'),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          Card(
            child: Column(
              children: [
                Obx(() {
                  final dark = Get.find<ThemeService>().themeMode.value ==
                      ThemeMode.dark;
                  return SwitchListTile(
                    secondary: Icon(dark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded),
                    title: const Text('Mode Gelap'),
                    subtitle: Text(dark ? 'Aktif' : 'Nonaktif'),
                    value: dark,
                    onChanged: (_) => controller.toggleTheme(),
                  );
                }),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('Tentang MagerTV'),
                  subtitle: const Text('Versi 1.0.0 · capstone SanberCode'),
                  onTap: () => Get.defaultDialog(
                    title: 'MagerTV',
                    middleText:
                        'Nonton dari kasur, catat dari sini.\n\nData & poster serial: TVmaze (CC BY-SA).\nDibangun dengan GetX MVVM, Dio, Firebase, dan Hive CE.',
                    textConfirm: 'Tutup',
                    onConfirm: () => Get.back(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.errorContainer,
              foregroundColor: theme.colorScheme.onErrorContainer,
            ),
            onPressed: () => Get.defaultDialog(
              title: 'Keluar dari MagerTV?',
              middleText: 'Sesi login kamu akan berakhir.',
              textConfirm: 'Keluar',
              textCancel: 'Batal',
              onConfirm: () {
                Get.back();
                controller.logout();
              },
            ),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Keluar dari Akun'),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text('Data & poster: TVmaze (CC BY-SA)',
                style: theme.textTheme.labelSmall),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) => Expanded(
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900)),
            Text(label,
                style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      );
}
