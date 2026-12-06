import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/stars.dart';
import '../../../routes/app_routes.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final show = controller.show;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 400,
                  width: double.infinity,
                  child: Hero(
                    tag: 'poster-${show.id}',
                    child: show.imageUrl.isEmpty
                        ? Container(color: theme.colorScheme.surfaceContainerHighest, child: const Icon(Icons.movie_filter_outlined, size: 64))
                        : Image.network(show.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                                color: theme.colorScheme.surfaceContainerHighest,
                                child: const Icon(Icons.broken_image_outlined, size: 64))),
                  ),
                ),
                SizedBox(
                  height: 400,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black38, theme.scaffoldBackgroundColor],
                        stops: [.45, 1],
                      ),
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
                      _CircleBtn(icon: Icons.arrow_back_ios_new_rounded, onTap: () => Get.back()),
                      _CircleBtn(icon: Icons.bookmarks_outlined, onTap: () => Get.toNamed(Routes.SAVED)),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(show.name, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    for (final g in show.genres)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: dark ? .18 : .10),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.primary.withValues(alpha: .5)),
                        ),
                        child: Text(g, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primarySoft)),
                      ),
                  ]),
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(children: [
                        Row(children: [
                          Icon(Icons.star_rounded, color: Colors.amber.shade600, size: 20),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                                'Rating komunitas: ${show.rating > 0 ? show.rating.toStringAsFixed(1) : '-'} · Rating saya: ',
                                style: theme.textTheme.bodyMedium),
                          ),
                          Obx(() => controller.saved.value == null
                              ? Text('belum dinilai', style: theme.textTheme.bodySmall)
                              : Stars(rating: controller.saved.value!.myRating, size: 18)),
                        ]),
                        const Divider(height: 20),
                        Wrap(spacing: 16, runSpacing: 6, children: [
                          _info(context, Icons.tv_rounded, show.status),
                          _info(context, Icons.translate_rounded, show.language),
                          _info(context, Icons.calendar_month, show.premiered),
                        ]),
                      ]),
                    ),
                  ),
                  const SectionHeader(title: 'Sinopsis'),
                  Text(show.summary, style: theme.textTheme.bodyMedium?.copyWith(height: 1.7)),
                  const SizedBox(height: 16),
                  Center(child: Text('Data & poster: TVmaze (CC BY-SA)', style: theme.textTheme.labelSmall)),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Obx(() => GradientButton(
                label: controller.saved.value == null ? 'Simpan ke Watchlist' : 'Perbarui Rating & Catatan',
                icon: Icons.bookmark_add_rounded,
                onPressed: controller.onSaveTap,
              )),
        ),
      ),
    );
  }

  Widget _info(BuildContext context, IconData icon, String value) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: Theme.of(context).colorScheme.outline),
        const SizedBox(width: 4),
        Text(value, style: Theme.of(context).textTheme.bodySmall),
      ]);
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.black38,
        shape: const CircleBorder(),
        child: IconButton(icon: Icon(icon, color: Colors.white), onPressed: onTap),
      );
}
