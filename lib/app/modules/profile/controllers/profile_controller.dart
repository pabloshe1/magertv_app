import 'dart:async';

import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/theme_service.dart';
import '../../../core/services/watchlist_service.dart';
import '../../../data/models/watchlist_item_model.dart';
import '../../../routes/app_routes.dart';

class ProfileController extends GetxController {
  final AuthService auth = Get.find<AuthService>();
  final WatchlistService service = Get.find<WatchlistService>();

  final items = <WatchlistItemModel>[].obs;
  StreamSubscription? _sub;

  @override
  void onInit() {
    super.onInit();
    _sub = service.streamItems().listen(items.assignAll);
  }

  void toggleTheme() => Get.find<ThemeService>().toggle();

  Future<void> logout() async {
    await auth.logout();
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
