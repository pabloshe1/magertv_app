import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/services/theme_service.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/hero_banner.dart';
import '../../../core/widgets/poster_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Row(children: const [BrandLogo(size: 28), SizedBox(width: 8), Text('MagerTV')]),
          actions: [
            Obx(() {
              final dark = Get.find<ThemeService>().themeMode.value == ThemeMode.dark;
              return IconButton(
                tooltip: dark ? 'Mode terang' : 'Mode gelap',
                icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                onPressed: () => Get.find<ThemeService>().toggle(),
              );
            }),
            IconButton(icon: const Icon(Icons.bookmarks_outlined), onPressed: () => Get.toNamed(Routes.SAVED)),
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
                      : IconButton(icon: const Icon(Icons.clear_rounded), onPressed: controller.clearSearch)),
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
            Obx(() => controller.infoMessage.value.isEmpty ? const SizedBox.shrink() : _banner(context)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) return _shimmer(context);
                if (controller.errorMessage.value.isNotEmpty) return _error(context);
                if (controller.shows.isEmpty) return _empty(context);
                final list = controller.visibleShows;
                final trending = [...controller.shows]..sort((a, b) => b.rating.compareTo(a.rating));
                final featured = controller.shows.firstWhere((s) => s.imageUrl.isNotEmpty, orElse: () => controller.shows.first);
                return CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: HeroBanner(show: featured)),
                    SliverToBoxAdapter(
                      child: SectionHeader(
                        title: 'Trending Sekarang',
                        trailing: Text('${controller.shows.length} serial', style: Theme.of(context).textTheme.bodySmall),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 210,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: trending.take(10).length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (_, i) => PosterCard(show: trending[i], width: 140),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SectionHeader(
                          title: controller.activeGenre.value == 'Semua' ? 'Semua Serial' : 'Genre: ${controller.activeGenre.value}'),
                    ),
                    if (list.isEmpty)
                      SliverToBoxAdapter(child: _emptyGenre(context))
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate((_, i) => PosterCard(show: list[i], hero: true), childCount: list.length),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, childAspectRatio: 0.62, crossAxisSpacing: 12, mainAxisSpacing: 12),
                        ),
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      );

  Widget _banner(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: Colors.amber.shade700.withValues(alpha: .15), borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Icon(Icons.cloud_off_rounded, size: 18, color: Colors.amber.shade800),
          const SizedBox(width: 8),
          Expanded(child: Obx(() => Text(controller.infoMessage.value, style: TextStyle(fontSize: 12, color: Colors.amber.shade900)))),
        ]),
      );

  Widget _shimmer(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: dark ? const Color(0xFF2A2A3E) : Colors.grey.shade300,
      highlightColor: dark ? const Color(0xFF3A3A52) : Colors.grey.shade100,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.62, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemCount: 8,
        itemBuilder: (_, __) => Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16))),
      ),
    );
  }

  Widget _error(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.wifi_off_rounded, size: 64, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 12),
            Text(controller.errorMessage.value, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton.icon(onPressed: controller.load, icon: const Icon(Icons.refresh_rounded), label: const Text('Coba Lagi')),
          ]),
        ),
      );

  Widget _empty(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Obx(() => Column(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.movie_filter_outlined, size: 64, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 12),
                Text('Tidak ada hasil untuk "${controller.query.value}"', textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text('Coba kata kunci lain, misalnya "office" atau "batman".',
                    textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
              ])),
        ),
      );

  Widget _emptyGenre(BuildContext context) => Padding(
        padding: const EdgeInsets.all(32),
        child: Column(children: [
          Icon(Icons.filter_alt_off_outlined, size: 56, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 12),
          Obx(() => Text('Tidak ada serial bergenre ${controller.activeGenre.value} di hasil ini.', textAlign: TextAlign.center)),
        ]),
      );
}
