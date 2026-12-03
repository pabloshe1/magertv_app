import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/show_model.dart';
import '../../../data/repository/show_repository.dart';

class HomeController extends GetxController {
  final ShowRepository _repo = ShowRepository();
  final searchC = TextEditingController();

  final shows = <ShowModel>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final query = ''.obs;

  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final q = query.value.trim();
      shows.value =
          q.isEmpty ? await _repo.getShows() : await _repo.searchShows(q);
    } catch (_) {
      shows.value = [];
      errorMessage.value =
          'Gagal memuat data dari TVMaze. Periksa koneksi internetmu.';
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
