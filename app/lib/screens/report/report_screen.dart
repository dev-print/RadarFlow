import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/models/report_type.dart';
import '../../providers/location_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/reports_provider.dart';

class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key});

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  ReportType? _selected;
  bool _submitting = false;
  bool _submitted = false;

  Future<void> _submit() async {
    if (_selected == null) return;
    final position = ref.read(currentLatLngProvider);
    final uid = ref.read(currentUserIdProvider) ?? 'anon';
    if (position == null) return;

    setState(() => _submitting = true);
    try {
      await ref.read(reportsRepositoryProvider).createReport(
            type: _selected!,
            position: position,
            userId: uid,
          );
      setState(() => _submitted = true);
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) context.pop();
    } catch (_) {
      setState(() => _submitting = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.genericError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.4,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: _submitted
              ? _SuccessView()
              : Column(
                  children: [
                    // Handle
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 8),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Text(
                        AppStrings.reportTitle,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),

                    Expanded(
                      child: GridView.count(
                        controller: scrollController,
                        crossAxisCount: 3,
                        padding: const EdgeInsets.all(16),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        children: ReportType.values.map((type) {
                          final isSelected = _selected == type;
                          return GestureDetector(
                            onTap: () => setState(() => _selected = type),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? type.color.withOpacity(0.15)
                                    : AppColors.card,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isSelected ? type.color : AppColors.border,
                                  width: isSelected ? 2 : 1,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: type.color.withOpacity(0.3),
                                          blurRadius: 12,
                                        )
                                      ]
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(type.icon,
                                      color: isSelected ? type.color : AppColors.textSecondary,
                                      size: 32),
                                  const SizedBox(height: 8),
                                  Text(
                                    type.displayName,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? type.color
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
                      child: ElevatedButton(
                        onPressed: (_selected != null && !_submitting) ? _submit : null,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.background,
                                ),
                              )
                            : const Text(AppStrings.reportSubmit),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _SuccessView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.success.withOpacity(0.1),
            ),
            child: const Icon(Icons.check, color: AppColors.success, size: 40),
          ),
          const SizedBox(height: 16),
          const Text(
            AppStrings.reportSuccess,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
