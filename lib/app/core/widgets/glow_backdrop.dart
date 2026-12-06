import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GlowBackdrop extends StatelessWidget {
  const GlowBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -120,
            left: -80,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: AppColors.gradient
                        .map((c) => c.withValues(alpha: dark ? .35 : .25))
                        .toList(),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -140,
            right: -90,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: dark ? .22 : .15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
