import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/local/show_cache.dart';
import '../../../data/models/show_model.dart';
import '../../../data/repository/show_repository.dart';

class HomeController extends GetxController {
  final ShowRepository _repo = ShowRepository();
  final searchC = TextEditingController();

  final shows = <ShowModel>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final infoMessage = ''.obs;
  final query = ''.obs;
  final activeGenre = 'Semua'.obs;

  static const genres = [
    'Semua',
    'Drama',
    'Comedy',
    'Crime',
    'Thriller',
    'Science-Fiction',
    'Fantasy',
    'Anime',
    'Documentary',
    'Romance',
  ];

  /// Filter genre diterapkan di sisi klien, sinkron dengan hasil pencarian.
  List<ShowModel> get visibleShows {
    final g = activeGenre.value;
    if (g == 'Semua') return shows.toList();
    return shows.where((s) => s.genres.contains(g)).toList();
  }

  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    errorMessage.value = '';
    infoMessage.value = '';
    try {
      final q = query.value.trim();
      final list =
          q.isEmpty ? await _repo.getShows() : await _repo.searchShows(q);
      shows.value = list;
      if (q.isEmpty) await ShowCache.save(list);
    } catch (_) {
      final cached = ShowCache.read();
      if (cached.isNotEmpty) {
        shows.value = cached;
        infoMessage.value = 'Offline: menampilkan cache terakhir.';
      } else {
        shows.value = [];
        errorMessage.value =
            'Gagal memuat data dari TVMaze. Periksa koneksi internetmu.';
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Debounce 500ms biar tidak menembak API tiap ketikan (rate limit TVMaze).
  void onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      query.value = value;
      load();
    });
  }

  void clearSearch() {
    searchC.clear();
    query.value = '';
    load();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchC.dispose();
    super.onClose();
  }
}
