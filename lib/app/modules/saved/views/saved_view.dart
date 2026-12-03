import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/stars.dart';
import '../../../data/models/watchlist_item_model.dart';
import '../controllers/saved_controller.dart';

class SavedView extends GetView<SavedController> {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist Saya')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Card(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(Icons.person_rounded,
                          color: theme.colorScheme.onPrimaryContainer),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.auth.userEmail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700)),
                          Text('Akun MagerTV',
                              style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Keluar',
                      icon: const Icon(Icons.logout_rounded),
                      onPressed: () => Get.defaultDialog(
                        title: 'Keluar dari MagerTV?',
                        middleText: 'Sesi login kamu akan berakhir.',
                        textConfirm: 'Keluar',
                        textCancel: 'Batal',
                        onConfirm: () {
                          Get.back();
                          controller.logout();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.items.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bookmark_border_rounded,
                            size: 64, color: theme.colorScheme.outline),
                        const SizedBox(height: 12),
                        const Text('Belum ada simpanan.'),
                        Text(
                          'Buka detail serial lalu tap "Simpan ke Watchlist".',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                itemCount: controller.items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _SavedTile(item: controller.items[i]),
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Center(
              child: Text('Data & poster: TVmaze (CC BY-SA)',
                  style: theme.textTheme.labelSmall),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedTile extends StatelessWidget {
  final WatchlistItemModel item;
  const _SavedTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<SavedController>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: item.imageUrl.isEmpty
                  ? Container(
                      width: 56,
                      height: 76,
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.movie_filter_outlined,
                          size: 24),
                    )
                  : Image.network(
                      item.imageUrl,
                      width: 56,
                      height: 76,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 56,
                        height: 76,
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: const Icon(Icons.broken_image_outlined,
                            size: 24),
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Stars(rating: item.myRating, size: 15),
                  if (item.note.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(item.note,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall),
                  ],
                  if (item.createdAt != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Disimpan ${item.createdAt!.day}/${item.createdAt!.month}/${item.createdAt!.year}',
                      style: theme.textTheme.labelSmall
                          ?.copyWith(color: theme.colorScheme.outline),
                    ),
                  ],
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Ubah',
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: () => controller.edit(item),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Hapus',
                  icon: Icon(Icons.delete_outline_rounded,
                      size: 20, color: theme.colorScheme.error),
                  onPressed: () => Get.defaultDialog(
                    title: 'Hapus catatan?',
                    middleText: item.title,
                    textConfirm: 'Hapus',
                    textCancel: 'Batal',
                    onConfirm: () {
                      Get.back();
                      controller.remove(item);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
