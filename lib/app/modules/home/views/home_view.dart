import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../data/models/show_model.dart';
import '../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('MagerTV'),
          actions: [
            Obx(() {
              final dark = Get.find<ThemeService>().themeMode.value ==
                  ThemeMode.dark;
              return IconButton(
                tooltip: dark ? 'Mode terang' : 'Mode gelap',
                icon: Icon(
                    dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                onPressed: () => Get.find<ThemeService>().toggle(),
              );
            }),
            IconButton(
              icon: const Icon(Icons.bookmarks_outlined),
              onPressed: () => Get.toNamed(Routes.SAVED),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                controller: controller.searchC,
                textInputAction: TextInputAction.search,
                onChanged: controller.onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Cari serial… contoh: office',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: Obx(() => controller.query.value.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: controller.clearSearch,
                        )),
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: Obx(() {
                final active = controller.activeGenre.value;
                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: HomeController.genres.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final g = HomeController.genres[i];
                    return FilterChip(
                      label: Text(g),
                      selected: active == g,
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => controller.activeGenre.value = g,
                    );
                  },
                );
              }),
            ),
            const SizedBox(height: 8),
            Obx(() => controller.infoMessage.value.isEmpty
                ? const SizedBox.shrink()
                : _banner(context)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) return _shimmer(context);
                if (controller.errorMessage.value.isNotEmpty) {
                  return _error(context);
                }
                if (controller.visibleShows.isEmpty) return _empty(context);
                return _grid(context);
              }),
            ),
          ],
        ),
      );

  Widget _banner(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.amber.shade700.withValues(alpha: .15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_rounded, size: 18, color: Colors.amber.shade800),
            const SizedBox(width: 8),
            Expanded(
              child: Obx(() => Text(
                    controller.infoMessage.value,
                    style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                  )),
            ),
          ],
        ),
      );

  Widget _grid(BuildContext context) => GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.62,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: controller.visibleShows.length,
        itemBuilder: (_, i) => _ShowCard(show: controller.visibleShows[i]),
      );

  Widget _shimmer(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: dark ? const Color(0xFF2A2A3E) : Colors.grey.shade300,
      highlightColor: dark ? const Color(0xFF3A3A52) : Colors.grey.shade100,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.62,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: 8,
        itemBuilder: (_, __) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  Widget _error(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_off_rounded,
                  size: 64, color: Theme.of(context).colorScheme.error),
              const SizedBox(height: 12),
              Text(controller.errorMessage.value,
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: controller.load,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );

  Widget _empty(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Obx(() {
            final q = controller.query.value.trim();
            final g = controller.activeGenre.value;
            final msg = q.isNotEmpty
                ? 'Tidak ada hasil untuk "$q"'
                : (g != 'Semua'
                    ? 'Tidak ada serial bergenre $g di hasil ini.'
                    : 'Belum ada data.');
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.movie_filter_outlined,
                    size: 64, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 12),
                Text(msg, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text('Coba kata kunci lain, misalnya "office" atau "batman".',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            );
          }),
        ),
      );
}

class _ShowCard extends StatelessWidget {
  final ShowModel show;
  const _ShowCard({required this.show});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Get.toNamed(Routes.DETAIL, arguments: show),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: show.imageUrl.isEmpty
                  ? Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.movie_filter_outlined,
                          size: 40),
                    )
                  : Image.network(
                      show.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: const Icon(Icons.broken_image_outlined,
                            size: 40),
                      ),
                    ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(show.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, height: 1.2)),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.star_rounded,
                            size: 16, color: Colors.amber.shade700),
                        const SizedBox(width: 4),
                        Text(
                            show.rating > 0
                                ? show.rating.toStringAsFixed(1)
                                : '-',
                            style: theme.textTheme.bodySmall),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(show.status,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                    if (show.genres.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(show.genres.take(2).join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600)),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
