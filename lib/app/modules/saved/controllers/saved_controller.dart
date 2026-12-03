import 'dart:async';

import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/watchlist_service.dart';
import '../../../core/widgets/rating_sheet.dart';
import '../../../data/models/watchlist_item_model.dart';
import '../../../routes/app_routes.dart';

class SavedController extends GetxController {
  final WatchlistService service = Get.find<WatchlistService>();
  final AuthService auth = Get.find<AuthService>();

  final items = <WatchlistItemModel>[].obs;
  StreamSubscription? _sub;

  @override
  void onInit() {
    super.onInit();
    _sub = service.streamItems().listen(items.assignAll);
  }

  Future<void> edit(WatchlistItemModel item) => showRatingSheet(
        title: item.title,
        initialRating: item.myRating,
        initialNote: item.note,
        onSave: (rating, note) async {
          await service.save(
            showId: item.showId,
            title: item.title,
            imageUrl: item.imageUrl,
            genres: item.genres,
            myRating: rating,
            note: note,
          );
          Get.snackbar('Diperbarui', 'Catatan ${item.title} disimpan.',
              snackPosition: SnackPosition.BOTTOM);
        },
      );

  Future<void> remove(WatchlistItemModel item) async {
    await service.delete(item.showId);
    Get.snackbar('Dihapus', '${item.title} keluar dari watchlist.',
        snackPosition: SnackPosition.BOTTOM);
  }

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
