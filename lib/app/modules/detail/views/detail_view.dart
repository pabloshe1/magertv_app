import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/stars.dart';
import '../../../routes/app_routes.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final show = controller.show;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: show.imageUrl.isEmpty
                      ? Container(
                          color: theme.colorScheme.surfaceContainerHighest,
                          child: const Icon(Icons.movie_filter_outlined,
                              size: 64),
                        )
                      : Image.network(
                          show.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color:
                                theme.colorScheme.surfaceContainerHighest,
                            child: const Icon(Icons.broken_image_outlined,
                                size: 64),
                          ),
                        ),
                ),
                Container(
                  height: 320,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black45, Colors.transparent],
                      stops: [0, .4],
                    ),
                  ),
                ),
                Positioned(
                  top: 44,
                  left: 12,
                  right: 12,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _CircleBtn(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () => Get.back()),
                      _CircleBtn(
                          icon: Icons.bookmarks_outlined,
                          onTap: () => Get.toNamed(Routes.SAVED)),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(show.name,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  if (show.genres.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final g in show.genres)
                          ActionChip(
                            label: Text(g),
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star_rounded,
                                  color: Colors.amber.shade700, size: 20),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Rating komunitas: ${show.rating > 0 ? show.rating.toStringAsFixed(1) : '-'} · Rating saya: ',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                              Obx(() => controller.saved.value == null
                                  ? Text('belum dinilai',
                                      style: theme.textTheme.bodySmall)
                                  : Stars(
                                      rating:
                                          controller.saved.value!.myRating,
                                      size: 18)),
                            ],
                          ),
                          const Divider(height: 20),
                          Wrap(
                            spacing: 16,
                            runSpacing: 6,
                            children: [
                              _info(Icons.tv_rounded, show.status),
                              _info(Icons.translate_rounded, show.language),
                              _info(Icons.calendar_month, show.premiered),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Sinopsis',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(show.summary,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(height: 1.6)),
                  const SizedBox(height: 20),
                  Obx(() => GradientButton(
                        label: controller.saved.value == null
                            ? 'Simpan ke Watchlist'
                            : 'Perbarui Rating & Catatan',
                        icon: Icons.bookmark_add_rounded,
                        onPressed: controller.onSaveTap,
                      )),
                  const SizedBox(height: 12),
                  Center(
                    child: Text('Data & poster: TVmaze (CC BY-SA)',
                        style: theme.textTheme.labelSmall),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(IconData icon, String value) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Theme.of(Get.context!).colorScheme.outline),
          const SizedBox(width: 4),
          Text(value, style: Theme.of(Get.context!).textTheme.bodySmall),
        ],
      );
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.black38,
        shape: const CircleBorder(),
        child: IconButton(
          icon: Icon(icon, color: Colors.white),
          onPressed: onTap,
        ),
      );
}
