import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../domain/entities.dart';
import '../domain/repositories.dart';

// Care log entries live in Firestore: users/{uid}/careLog/{entryId}
class FirestoreCareLogRepository implements CareLogRepository {
  CollectionReference<Map<String, dynamic>>? get _col {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('careLog');
  }

  // No orderBy here, so no special Firestore index is needed: we sort in Dart.
  @override
  Stream<List<CareEntry>> watch(String itemId) {
    final col = _col;
    if (col == null) return Stream.value([]);
    return col.where('itemId', isEqualTo: itemId).snapshots().map((snap) {
      final rows = snap.docs.map((d) {
        final m = d.data();
        final created =
            (m['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();
        return (created, entryFromMap(m, created));
      }).toList()
        ..sort((a, b) => b.$1.compareTo(a.$1)); // newest first
      return rows.map((r) => r.$2).toList();
    });
  }

  @override
  Future<void> add(String itemId, String title, String category,
      {bool isNote = false}) async {
    final col = _col;
    if (col == null) throw Exception('Please sign in first');
    await col.add({
      'itemId': itemId,
      'title': title,
      'category': category,
      'isNote': isNote,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Turns a Firestore document into a CareEntry (easy to unit test).
  static CareEntry entryFromMap(Map<String, dynamic> m, DateTime created,
      {DateTime? now}) {
    return CareEntry(
      title: m['title'] as String? ?? '',
      time: '${created.hour}:${created.minute.toString().padLeft(2, '0')}',
      day: dayLabel(created, now: now),
      category: m['category'] as String? ?? 'Other',
      isNote: m['isNote'] as bool? ?? false,
    );
  }

  static String dayLabel(DateTime d, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final today = DateTime(n.year, n.month, n.day);
    final day = DateTime(d.year, d.month, d.day);
    final diff = today.difference(day).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${d.day}/${d.month}/${d.year}';
  }
}
