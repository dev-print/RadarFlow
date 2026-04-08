import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  const UserModel({
    required this.uid,
    required this.displayName,
    this.points = 0,
    this.reportCount = 0,
  });

  final String uid;
  final String displayName;
  final int points;
  final int reportCount;

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      displayName: data['displayName'] as String? ?? 'Fahrer',
      points: data['points'] as int? ?? 0,
      reportCount: data['reportCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'displayName': displayName,
      'points': points,
      'reportCount': reportCount,
    };
  }

  factory UserModel.anonymous(String uid) {
    return UserModel(uid: uid, displayName: 'Fahrer ${uid.substring(0, 5)}');
  }
}
