import 'package:hive_ce/hive_ce.dart';

import '../models/show_model.dart';

/// Cache daftar home biar aplikasi tetap berisi saat offline/mode pesawat.
class ShowCache {
  static const boxName = 'show_cache';
  static Box<ShowModel> get _box => Hive.box<ShowModel>(boxName);

  static Future<void> save(List<ShowModel> items) async {
    final box = _box;
    await box.clear();
    await box.putAll({for (final s in items.take(60)) '${s.id}': s});
  }

  static List<ShowModel> read() => _box.values.toList();
}
