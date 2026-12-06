import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/watchlist_service.dart';
import '../../../core/widgets/rating_sheet.dart';
import '../../../data/models/watchlist_item_model.dart';

/// Watchlist murni: hanya daftar simpanan. Profil & logout pindah ke modul profile.
class SavedController extends GetxController {
  final WatchlistService service = Get.find<WatchlistService>();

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
    Get.snackbar(
      'Dihapus',
      '${item.title} keluar dari watchlist.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 4),
      mainButton: TextButton(
        onPressed: () async {
          await service.save(
            showId: item.showId,
            title: item.title,
            imageUrl: item.imageUrl,
            genres: item.genres,
            myRating: item.myRating,
            note: item.note,
          );
          Get.closeCurrentSnackbar();
        },
        child: const Text('URUNGKAN',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
      ),
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
