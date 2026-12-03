import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BrandLogo extends StatelessWidget {
  final double size;
  const BrandLogo({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: AppColors.gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(size * 0.28),
          boxShadow: [
            BoxShadow(
                color: AppColors.primary.withValues(alpha: .35),
                blurRadius: 14,
                offset: const Offset(0, 6)),
          ],
        ),
        child: Icon(Icons.live_tv_rounded,
            color: Colors.white, size: size * 0.55),
      );
}
