import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../data/models/watchlist_item_model.dart';
import 'auth_service.dart';

class WatchlistService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final AuthService _auth = Get.find<AuthService>();

  /// Koleksi pribadi per-uid: users/{uid}/watchlist
  CollectionReference<Map<String, dynamic>>? _col() {
    final uid = _auth.user?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('watchlist');
  }

  /// Read real-time; urut terbaru di sisi klien (aman utk serverTimestamp pending).
  Stream<List<WatchlistItemModel>> streamItems() {
    final col = _col();
    if (col == null) return Stream.value(const []);
    return col.snapshots().map((snap) {
      final epoch = DateTime.fromMillisecondsSinceEpoch(0);
      return snap.docs.map(WatchlistItemModel.fromFirestore).toList()
        ..sort((a, b) => (b.createdAt ?? epoch).compareTo(a.createdAt ?? epoch));
    });
  }

  Future<WatchlistItemModel?> getItem(int showId) async {
    final col = _col();
    if (col == null) return null;
    final doc = await col.doc('$showId').get();
    return doc.exists ? WatchlistItemModel.fromFirestore(doc) : null;
  }

  /// Create & Update (doc ID = showId -> anti duplikat, merge: true).
  Future<void> save({
    required int showId,
    required String title,
    required String imageUrl,
    required List<String> genres,
    required int myRating,
    required String note,
  }) async {
    final col = _col();
    if (col == null) throw AuthFailure('Masuk dulu untuk menyimpan.');
    await col.doc('$showId').set(
      {
        'showId': showId,
        'title': title,
        'imageUrl': imageUrl,
        'genres': genres,
        'myRating': myRating,
        'note': note,
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Future<void> delete(int showId) async {
    final col = _col();
    if (col == null) return;
    await col.doc('$showId').delete();
  }
}
