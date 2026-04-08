import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import '../data/models/report_model.dart';
import '../data/repositories/reports_repository.dart';
import 'location_provider.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => ReportsRepository(),
);

final nearbyReportsProvider = StreamProvider<List<ReportModel>>((ref) {
  final latLng = ref.watch(currentLatLngProvider);
  if (latLng == null) return const Stream.empty();
  return ref.watch(reportsRepositoryProvider).watchNearby(center: latLng);
});

final recentReportsProvider = StreamProvider<List<ReportModel>>((ref) {
  return ref.watch(reportsRepositoryProvider).watchRecent();
});

final createReportProvider = Provider<Future<String> Function({
  required ReportType type,
  required LatLng position,
  required String userId,
})>((ref) {
  return ({required type, required position, required userId}) =>
      ref.read(reportsRepositoryProvider).createReport(
            type: type,
            position: position,
            userId: userId,
          );
});

// Re-export for convenience
export '../data/models/report_type.dart';
