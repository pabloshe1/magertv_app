import 'package:get/get.dart';

import '../../../core/middleware/auth_middleware.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/watchlist_service.dart';
import '../../../core/widgets/rating_sheet.dart';
import '../../../data/models/show_model.dart';
import '../../../data/models/watchlist_item_model.dart';
import '../../../routes/app_routes.dart';

class DetailController extends GetxController {
  final ShowModel show = Get.arguments as ShowModel;
  final WatchlistService service = Get.find<WatchlistService>();
  final AuthService auth = Get.find<AuthService>();
  final saved = Rxn<WatchlistItemModel>();

  @override
  void onInit() {
    super.onInit();
    refreshSaved();
  }

  Future<void> refreshSaved() async {
    if (!auth.isLoggedIn) {
      saved.value = null;
      return;
    }
    saved.value = await service.getItem(show.id);
  }

  Future<void> onSaveTap() async {
    if (!auth.isLoggedIn) {
      PendingRoute.set(Routes.DETAIL, show);
      Get.snackbar('Belum masuk',
          'Masuk dulu biar bisa simpan rating & catatan.',
          snackPosition: SnackPosition.BOTTOM);
      Get.toNamed(Routes.LOGIN);
      return;
    }
    await showRatingSheet(
      title: show.name,
      initialRating: saved.value?.myRating ?? 0,
      initialNote: saved.value?.note ?? '',
      onSave: (rating, note) async {
        await service.save(
          showId: show.id,
          title: show.name,
          imageUrl: show.imageUrl,
          genres: show.genres,
          myRating: rating,
          note: note,
        );
        await refreshSaved();
        Get.snackbar('Tersimpan', '${show.name} masuk watchlist kamu. ⭐',
            snackPosition: SnackPosition.BOTTOM);
      },
    );
  }
}
