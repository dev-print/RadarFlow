import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import 'report_type.dart';

class ReportModel {
  const ReportModel({
    required this.id,
    required this.type,
    required this.lat,
    required this.lng,
    required this.userId,
    required this.timestamp,
    this.confirmations = 0,
    this.denials = 0,
    this.active = true,
  });

  final String id;
  final ReportType type;
  final double lat;
  final double lng;
  final String userId;
  final DateTime timestamp;
  final int confirmations;
  final int denials;
  final bool active;

  LatLng get position => LatLng(lat, lng);

  factory ReportModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReportModel(
      id: doc.id,
      type: ReportType.fromFirestore(data['type'] as String? ?? 'hazard'),
      lat: (data['lat'] as num).toDouble(),
      lng: (data['lng'] as num).toDouble(),
      userId: data['userId'] as String? ?? '',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      confirmations: data['confirmations'] as int? ?? 0,
      denials: data['denials'] as int? ?? 0,
      active: data['active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'type': type.firestoreValue,
      'lat': lat,
      'lng': lng,
      'userId': userId,
      'timestamp': Timestamp.fromDate(timestamp),
      'confirmations': confirmations,
      'denials': denials,
      'active': active,
    };
  }

  ReportModel copyWith({
    int? confirmations,
    int? denials,
    bool? active,
  }) {
    return ReportModel(
      id: id,
      type: type,
      lat: lat,
      lng: lng,
      userId: userId,
      timestamp: timestamp,
      confirmations: confirmations ?? this.confirmations,
      denials: denials ?? this.denials,
      active: active ?? this.active,
    );
  }
}
