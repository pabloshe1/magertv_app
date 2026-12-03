import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('MagerTV'),
          actions: [
            IconButton(
              icon: const Icon(Icons.bookmarks_outlined),
              onPressed: () => Get.snackbar('Segera hadir',
                  'Halaman Saved dibangun di branch feat/detail-firestore'),
            ),
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Obx(() => Text(controller.message.value,
                textAlign: TextAlign.center)),
          ),
        ),
      );
}
