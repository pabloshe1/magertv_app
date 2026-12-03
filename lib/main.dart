import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/services/watchlist_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(AuthService());
  Get.put(WatchlistService());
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
        initialRoute: AppPages.initialRoute,
        getPages: AppPages.routes,
      );
}
