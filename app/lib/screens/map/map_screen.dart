import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/location_provider.dart';
import '../../providers/reports_provider.dart';
import 'widgets/radar_marker.dart';
import 'widgets/speed_hud.dart';
import 'widgets/report_fab.dart';
import 'widgets/search_bar_widget.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _mapController = MapController();
  bool _followUser = true;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final position = ref.watch(currentLatLngProvider);
    final reports = ref.watch(nearbyReportsProvider);
    final speedMs = ref.watch(currentSpeedMsProvider);

    // Follow user position
    ref.listen(currentLatLngProvider, (_, next) {
      if (_followUser && next != null) {
        _mapController.move(next, _mapController.camera.zoom);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: position ?? const LatLng(52.52, 13.405),
              initialZoom: 15,
              onPositionChanged: (_, hasGesture) {
                if (hasGesture && _followUser) {
                  setState(() => _followUser = false);
                }
              },
            ),
            children: [
              // OSM tile layer
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.radarflow.app',
                tileProvider: NetworkTileProvider(),
              ),

              // Report markers
              MarkerLayer(
                markers: reports.when(
                  data: (list) => list.map((r) {
                    return Marker(
                      point: r.position,
                      width: 40,
                      height: 40,
                      child: RadarMarker(report: r),
                    );
                  }).toList(),
                  loading: () => [],
                  error: (_, __) => [],
                ),
              ),

              // User location marker
              if (position != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: position,
                      width: 24,
                      height: 24,
                      child: _UserLocationMarker(),
                    ),
                  ],
                ),
            ],
          ),

          // Search bar (top)
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 16,
            right: 16,
            child: SearchBarWidget(
              onDestinationSelected: (lat, lng, name) {
                context.push('/navigation', extra: {
                  'lat': lat,
                  'lng': lng,
                  'name': name,
                });
              },
            ),
          ),

          // Speed HUD (bottom left)
          Positioned(
            bottom: 16,
            left: 16,
            child: SpeedHud(speedMs: speedMs),
          ),

          // Re-center button
          if (!_followUser)
            Positioned(
              bottom: 16,
              right: 80,
              child: FloatingActionButton.small(
                heroTag: 'recenter',
                backgroundColor: AppColors.surface,
                onPressed: () {
                  setState(() => _followUser = true);
                  if (position != null) {
                    _mapController.move(position, 15);
                  }
                },
                child: const Icon(Icons.my_location, color: AppColors.primary),
              ),
            ),

          // Report FAB (bottom right)
          Positioned(
            bottom: 16,
            right: 16,
            child: ReportFab(
              onReport: (type) async {
                if (position == null) return;
                final uid = ref.read(currentUserIdProvider) ?? 'anon';
                await ref.read(reportsRepositoryProvider).createReport(
                      type: type,
                      position: position,
                      userId: uid,
                    );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${type.displayName} gemeldet. Danke!',
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                      backgroundColor: AppColors.surface,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _UserLocationMarker extends StatefulWidget {
  @override
  State<_UserLocationMarker> createState() => _UserLocationMarkerState();
}

class _UserLocationMarkerState extends State<_UserLocationMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _pulseAnim = Tween<double>(begin: 0.5, end: 1.5).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _pulseAnim,
          builder: (_, __) => Transform.scale(
            scale: _pulseAnim.value,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.2 * (2 - _pulseAnim.value)),
              ),
            ),
          ),
        ),
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.5),
                blurRadius: 8,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
