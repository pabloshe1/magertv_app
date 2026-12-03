import 'package:cloud_firestore/cloud_firestore.dart';

class WatchlistItemModel {
  final int showId;
  final String title;
  final String imageUrl;
  final List<String> genres;
  final int myRating;
  final String note;
  final DateTime? createdAt;

  const WatchlistItemModel({
    required this.showId,
    required this.title,
    required this.imageUrl,
    required this.genres,
    required this.myRating,
    required this.note,
    this.createdAt,
  });

  factory WatchlistItemModel.fromFirestore(DocumentSnapshot doc) {
    final j = (doc.data() as Map<String, dynamic>?) ?? {};
    final ts = j['createdAt'];
    return WatchlistItemModel(
      showId: (j['showId'] as num?)?.toInt() ?? (int.tryParse(doc.id) ?? 0),
      title: (j['title'] as String?) ?? '-',
      imageUrl: (j['imageUrl'] as String?) ?? '',
      genres: (j['genres'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      myRating: (j['myRating'] as num?)?.toInt() ?? 0,
      note: (j['note'] as String?) ?? '',
      createdAt: ts is Timestamp ? ts.toDate() : null,
    );
  }
}
