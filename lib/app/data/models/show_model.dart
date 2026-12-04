import 'package:hive_ce/hive_ce.dart';

part 'show_model.g.dart';

@HiveType(typeId: 1)
class ShowModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final List<String> genres;
  @HiveField(3)
  final String imageUrl;
  @HiveField(4)
  final double rating;
  @HiveField(5)
  final String summary;
  @HiveField(6)
  final String status;
  @HiveField(7)
  final String language;
  @HiveField(8)
  final String premiered;

  const ShowModel({
    required this.id,
    required this.name,
    required this.genres,
    required this.imageUrl,
    required this.rating,
    required this.summary,
    required this.status,
    required this.language,
    required this.premiered,
  });

  /// Semua field null-safe: image/rating/genres terbukti bisa null di data nyata.
  factory ShowModel.fromJson(Map<String, dynamic> json) {
    final image = json['image'] as Map<String, dynamic>?;
    final rating = json['rating'] as Map<String, dynamic>?;
    return ShowModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? 'Tanpa judul',
      genres: (json['genres'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      imageUrl: (image?['medium'] as String?) ?? '',
      rating: (rating?['average'] as num?)?.toDouble() ?? 0,
      summary: stripHtml((json['summary'] as String?) ?? ''),
      status: (json['status'] as String?) ?? '-',
      language: (json['language'] as String?) ?? '-',
      premiered: (json['premiered'] as String?) ?? '-',
    );
  }

  static String stripHtml(String s) {
    final clean = s.replaceAll(RegExp(r'<[^>]*>'), '').trim();
    return clean.isEmpty ? '-' : clean;
  }
}
