import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/theme/app_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MagerTVApp());
}

class MagerTVApp extends StatelessWidget {
  const MagerTVApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
        title: 'MagerTV',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        home: const _SetupCheckView(),
      );
}

class _SetupCheckView extends StatelessWidget {
  const _SetupCheckView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: AppColors.gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(Icons.live_tv_rounded,
                    color: Colors.white, size: 52),
              ),
              const SizedBox(height: 16),
              const Text('MagerTV',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
              Text('Nonton dari kasur, catat dari sini',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 12),
              const Chip(label: Text('Setup struktur + Firebase OK ✅')),
            ],
          ),
        ),
      );
}
