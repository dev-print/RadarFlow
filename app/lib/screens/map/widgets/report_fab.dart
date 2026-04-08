import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/report_type.dart';

class ReportFab extends StatefulWidget {
  const ReportFab({super.key, required this.onReport});
  final void Function(ReportType) onReport;

  @override
  State<ReportFab> createState() => _ReportFabState();
}

class _ReportFabState extends State<ReportFab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _isOpen = !_isOpen);
    if (_isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _report(ReportType type) {
    _toggle();
    widget.onReport(type);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Type buttons (shown when open)
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: ReportType.values.reversed.map((type) {
                final index = ReportType.values.reversed.toList().indexOf(type);
                final delay = index * 0.1;
                final animValue = (_controller.value - delay).clamp(0.0, 1.0) /
                    (1.0 - delay).clamp(0.01, 1.0);
                return Opacity(
                  opacity: animValue.clamp(0, 1),
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - animValue)),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _TypeButton(
                        type: type,
                        onTap: () => _report(type),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
        if (_isOpen) const SizedBox(height: 4),

        // Main FAB
        FloatingActionButton(
          heroTag: 'report_fab',
          backgroundColor: AppColors.warning,
          onPressed: _toggle,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => Transform.rotate(
              angle: _controller.value * 0.785, // 45 degrees
              child: Icon(
                _isOpen ? Icons.close : Icons.add_alert,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TypeButton extends StatelessWidget {
  const _TypeButton({required this.type, required this.onTap});
  final ReportType type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: type.color.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(type.icon, color: type.color, size: 18),
            const SizedBox(width: 8),
            Text(
              type.displayName,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
