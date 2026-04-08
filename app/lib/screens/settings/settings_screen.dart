import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

final _warningDistanceProvider = StateProvider<int>((ref) => 300);
final _useMphProvider = StateProvider<bool>((ref) => false);
final _notificationsProvider = StateProvider<bool>((ref) => true);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final warningDist = ref.watch(_warningDistanceProvider);
    final useMph = ref.watch(_useMphProvider);
    final notifications = ref.watch(_notificationsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Text(
                  AppStrings.settings,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),

            // Section: Warnungen
            SliverToBoxAdapter(
              child: _SectionHeader(title: 'Warnungen'),
            ),
            SliverToBoxAdapter(
              child: _SettingsCard(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppStrings.warningDistance,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primaryGlow,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '$warningDist m',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: warningDist.toDouble(),
                          min: 100,
                          max: 1000,
                          divisions: 9,
                          activeColor: AppColors.primary,
                          inactiveColor: AppColors.border,
                          onChanged: (v) => ref
                              .read(_warningDistanceProvider.notifier)
                              .state = v.toInt(),
                        ),
                      ],
                    ),
                  ),
                  _Divider(),
                  _SwitchTile(
                    title: AppStrings.notifications,
                    subtitle: 'Blitzer-Push-Benachrichtigungen',
                    value: notifications,
                    onChanged: (v) =>
                        ref.read(_notificationsProvider.notifier).state = v,
                  ),
                ],
              ),
            ),

            // Section: Anzeige
            SliverToBoxAdapter(child: _SectionHeader(title: 'Anzeige')),
            SliverToBoxAdapter(
              child: _SettingsCard(
                children: [
                  _SwitchTile(
                    title: AppStrings.speedUnit,
                    subtitle: useMph ? 'mph' : 'km/h',
                    value: useMph,
                    onChanged: (v) =>
                        ref.read(_useMphProvider.notifier).state = v,
                  ),
                ],
              ),
            ),

            // Section: Über
            SliverToBoxAdapter(child: _SectionHeader(title: 'Über')),
            SliverToBoxAdapter(
              child: _SettingsCard(
                children: [
                  _InfoTile(
                    title: AppStrings.about,
                    subtitle: 'Community-basierte Blitzer-App',
                    icon: Icons.info_outline,
                  ),
                  _Divider(),
                  _InfoTile(
                    title: AppStrings.version,
                    subtitle: '1.0.0',
                    icon: Icons.tag,
                  ),
                  _Divider(),
                  _InfoTile(
                    title: 'Datenschutz',
                    subtitle: 'Datenschutzerklärung lesen',
                    icon: Icons.privacy_tip_outlined,
                    showArrow: true,
                  ),
                  _Divider(),
                  _InfoTile(
                    title: 'Feedback',
                    subtitle: 'App bewerten oder Fehler melden',
                    icon: Icons.star_outline,
                    showArrow: true,
                  ),
                ],
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.textHint,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600)),
                Text(subtitle,
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.showArrow = false,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600)),
                Text(subtitle,
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          if (showArrow)
            const Icon(Icons.chevron_right, color: AppColors.textHint, size: 20),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.divider);
  }
}
