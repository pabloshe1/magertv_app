import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/services/theme_service.dart';
import 'app/core/services/watchlist_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/data/local/show_cache.dart';
import 'app/data/models/show_model.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  Hive.registerAdapter(ShowModelAdapter());
  await Hive.openBox<ShowModel>(ShowCache.boxName);
  Get.put(AuthService());
  Get.put(WatchlistService());
  await Get.putAsync(() => ThemeService().init());
  runApp(const MagerTVApp());
}

class MagerTVApp extends StatelessWidget {
  const MagerTVApp({super.key});

  @override
  Widget build(BuildContext context) => Obx(() => GetMaterialApp(
        title: 'MagerTV',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: Get.find<ThemeService>().themeMode.value,
        initialRoute: AppPages.initialRoute,
        getPages: AppPages.routes,
      ));
}
