import 'package:flutter/material.dart';

/// Logo brand MagerTV dari assets/logo/logo.png (dipakai splash, login,
/// register, dan AppBar home — satu sumber, semua tempat ikut berubah).
class BrandLogo extends StatelessWidget {
  final double size;
  const BrandLogo({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.28),
        child: Image.asset(
          'assets/logo/logo.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
}
