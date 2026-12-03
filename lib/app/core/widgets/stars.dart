import 'package:flutter/material.dart';

class Stars extends StatelessWidget {
  final int rating;
  final double size;
  const Stars({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          5,
          (i) => Icon(
            i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
            size: size,
            color: Colors.amber.shade700,
          ),
        ),
      );
}
