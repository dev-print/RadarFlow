import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/speed_utils.dart';

class SpeedHud extends StatelessWidget {
  const SpeedHud({super.key, required this.speedMs, this.limitKmh});
  final double speedMs;
  final int? limitKmh;

  @override
  Widget build(BuildContext context) {
    final speedKmh = SpeedUtils.msToKmh(speedMs);
    final isOver = limitKmh != null && SpeedUtils.isOverLimit(speedMs, limitKmh!);
    final borderColor = isOver ? AppColors.danger : AppColors.primary;

    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: borderColor, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.3),
            blurRadius: 16,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            speedKmh.toStringAsFixed(0),
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: isOver ? AppColors.danger : AppColors.textPrimary,
              height: 1,
            ),
          ),
          Text(
            'km/h',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
