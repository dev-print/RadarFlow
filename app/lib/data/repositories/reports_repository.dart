import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import '../models/report_model.dart';
import '../models/report_type.dart';
import '../../core/utils/location_utils.dart';

class ReportsRepository {
  ReportsRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _col =>
      _firestore.collection('reports');

  /// Stream of active reports within [radiusMetres] of [center].
  Stream<List<ReportModel>> watchNearby({
    required LatLng center,
    double radiusMetres = 10000,
  }) {
    final box = LocationUtils.boundingBox(center, radiusMetres);
    return _col
        .where('active', isEqualTo: true)
        .where('lat', isGreaterThanOrEqualTo: box.minLat)
        .where('lat', isLessThanOrEqualTo: box.maxLat)
        .snapshots()
        .map((snap) => snap.docs
            .map(ReportModel.fromFirestore)
            .where((r) =>
                r.lng >= box.minLng &&
                r.lng <= box.maxLng)
            .toList());
  }

  /// Stream of the most recent active reports (for community feed).
  Stream<List<ReportModel>> watchRecent({int limit = 50}) {
    return _col
        .where('active', isEqualTo: true)
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(ReportModel.fromFirestore).toList());
  }

  /// Create a new report.
  Future<String> createReport({
    required ReportType type,
    required LatLng position,
    required String userId,
  }) async {
    final doc = _col.doc();
    final report = ReportModel(
      id: doc.id,
      type: type,
      lat: position.latitude,
      lng: position.longitude,
      userId: userId,
      timestamp: DateTime.now(),
    );
    await doc.set(report.toFirestore());
    return doc.id;
  }

  /// Confirm (thumbs up) a report.
  Future<void> confirm(String reportId, String userId) async {
    await _firestore.runTransaction((tx) async {
      final ref = _col.doc(reportId);
      final snap = await tx.get(ref);
      if (!snap.exists) return;
      final report = ReportModel.fromFirestore(snap);
      tx.update(ref, {'confirmations': report.confirmations + 1});
    });
  }

  /// Deny (thumbs down) a report — deactivates if denials exceed threshold.
  Future<void> deny(String reportId, String userId) async {
    await _firestore.runTransaction((tx) async {
      final ref = _col.doc(reportId);
      final snap = await tx.get(ref);
      if (!snap.exists) return;
      final report = ReportModel.fromFirestore(snap);
      final newDenials = report.denials + 1;
      final shouldDeactivate = newDenials > 3 && newDenials > report.confirmations * 2;
      tx.update(ref, {
        'denials': newDenials,
        if (shouldDeactivate) 'active': false,
      });
    });
  }

  /// Auto-expire reports older than 2 hours (called client-side as best-effort).
  Future<void> expireOldReports() async {
    final cutoff = DateTime.now().subtract(const Duration(hours: 2));
    final snap = await _col
        .where('active', isEqualTo: true)
        .where('timestamp', isLessThan: Timestamp.fromDate(cutoff))
        .get();
    final batch = _firestore.batch();
    for (final doc in snap.docs) {
      batch.update(doc.reference, {'active': false});
    }
    await batch.commit();
  }
}
