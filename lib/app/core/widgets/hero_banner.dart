import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/show_model.dart';
import '../../routes/app_routes.dart';
import '../theme/app_theme.dart';
import 'gradient_button.dart';

class HeroBanner extends StatelessWidget {
  final ShowModel show;
  const HeroBanner({super.key, required this.show});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return SizedBox(
      height: 420,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (show.imageUrl.isEmpty)
            Container(color: theme.colorScheme.surfaceContainerHighest)
          else
            Image.network(show.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: theme.colorScheme.surfaceContainerHighest)),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black26, theme.scaffoldBackgroundColor],
                stops: [.35, 1],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  children: [
                    for (final g in show.genres.take(3))
                      Text(g,
                          style: const TextStyle(
                              color: AppColors.primarySoft,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w700,
                              fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(show.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900, color: dark ? Colors.white : AppColors.inkLight)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Colors.amber.shade600, size: 18),
                    const SizedBox(width: 4),
                    Text('${show.rating > 0 ? show.rating.toStringAsFixed(1) : '-'} · ${show.status}',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: GradientButton(
                        label: 'Lihat Detail',
                        icon: Icons.play_arrow_rounded,
                        onPressed: () => Get.toNamed(Routes.DETAIL, arguments: show),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: () => Get.toNamed(Routes.SAVED),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: dark ? Colors.white : AppColors.inkLight,
                          side: BorderSide(color: dark ? Colors.white38 : Colors.black26),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                        ),
                        icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                        label: const Text('Watchlist'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
