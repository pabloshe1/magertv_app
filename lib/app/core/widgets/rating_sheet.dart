import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'gradient_button.dart';

/// Bottom sheet rating 1-5 bintang + catatan pribadi.
Future<void> showRatingSheet({
  required String title,
  int initialRating = 0,
  String initialNote = '',
  required Future<void> Function(int rating, String note) onSave,
}) =>
    Get.bottomSheet(
      _RatingSheet(
        title: title,
        initialRating: initialRating,
        initialNote: initialNote,
        onSave: onSave,
      ),
      isScrollControlled: true,
    );

class _RatingSheet extends StatefulWidget {
  final String title;
  final int initialRating;
  final String initialNote;
  final Future<void> Function(int rating, String note) onSave;

  const _RatingSheet({
    required this.title,
    required this.initialRating,
    required this.initialNote,
    required this.onSave,
  });

  @override
  State<_RatingSheet> createState() => _RatingSheetState();
}

class _RatingSheetState extends State<_RatingSheet> {
  // State lokal UI sheet (bukan state bisnis aplikasi).
  late int _rating = widget.initialRating;
  late final TextEditingController _noteC =
      TextEditingController(text: widget.initialNote);
  bool _saving = false;

  @override
  void dispose() {
    _noteC.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_rating == 0) {
      Get.snackbar('Rating belum dipilih', 'Ketuk 1-5 bintang dulu ya.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSave(_rating, _noteC.text.trim());
      Get.back();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius:
              const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (i) => IconButton(
                  icon: Icon(
                    i < _rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: Colors.amber.shade700,
                    size: 34,
                  ),
                  onPressed: () => setState(() => _rating = i + 1),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _noteC,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan pribadi (opsional)',
                hintText: 'Contoh: lanjut episode 5, plot twist gila…',
              ),
            ),
            const SizedBox(height: 16),
            GradientButton(
              label: 'Simpan',
              icon: Icons.bookmark_add_rounded,
              loading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
