import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

enum ReportType {
  speedCamera,
  police,
  accident,
  hazard,
  roadwork;

  String get displayName {
    switch (this) {
      case ReportType.speedCamera:
        return AppStrings.speedCamera;
      case ReportType.police:
        return AppStrings.police;
      case ReportType.accident:
        return AppStrings.accident;
      case ReportType.hazard:
        return AppStrings.hazard;
      case ReportType.roadwork:
        return AppStrings.roadwork;
    }
  }

  String get firestoreValue {
    switch (this) {
      case ReportType.speedCamera:
        return 'speed_camera';
      case ReportType.police:
        return 'police';
      case ReportType.accident:
        return 'accident';
      case ReportType.hazard:
        return 'hazard';
      case ReportType.roadwork:
        return 'roadwork';
    }
  }

  Color get color {
    switch (this) {
      case ReportType.speedCamera:
        return AppColors.speedCamera;
      case ReportType.police:
        return AppColors.police;
      case ReportType.accident:
        return AppColors.accident;
      case ReportType.hazard:
        return AppColors.hazard;
      case ReportType.roadwork:
        return AppColors.roadwork;
    }
  }

  IconData get icon {
    switch (this) {
      case ReportType.speedCamera:
        return Icons.speed;
      case ReportType.police:
        return Icons.local_police;
      case ReportType.accident:
        return Icons.car_crash;
      case ReportType.hazard:
        return Icons.warning_amber;
      case ReportType.roadwork:
        return Icons.construction;
    }
  }

  static ReportType fromFirestore(String value) {
    switch (value) {
      case 'speed_camera':
        return ReportType.speedCamera;
      case 'police':
        return ReportType.police;
      case 'accident':
        return ReportType.accident;
      case 'hazard':
        return ReportType.hazard;
      case 'roadwork':
        return ReportType.roadwork;
      default:
        return ReportType.hazard;
    }
  }
}
