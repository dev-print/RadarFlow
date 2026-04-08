import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/location_utils.dart';
import '../../data/models/route_state.dart';
import '../../providers/location_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/reports_provider.dart';
import '../map/widgets/speed_hud.dart';
import '../map/widgets/radar_marker.dart';

class NavigationScreen extends ConsumerStatefulWidget {
  const NavigationScreen({
    super.key,
    required this.destinationLat,
    required this.destinationLng,
    required this.destinationName,
  });

  final double destinationLat;
  final double destinationLng;
  final String destinationName;

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  final _mapController = MapController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startNav());
  }

  Future<void> _startNav() async {
    final origin = ref.read(currentLatLngProvider);
    if (origin == null) return;
    await ref.read(routeStateProvider.notifier).startNavigation(
          origin: origin,
          destination: LatLng(widget.destinationLat, widget.destinationLng),
          destinationName: widget.destinationName,
        );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routeState = ref.watch(routeStateProvider);
    final position = ref.watch(currentLatLngProvider);
    final speedMs = ref.watch(currentSpeedMsProvider);
    final reports = ref.watch(nearbyReportsProvider);

    // Follow user
    ref.listen(currentLatLngProvider, (_, next) {
      if (next != null) _mapController.move(next, _mapController.camera.zoom);
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: position ?? LatLng(widget.destinationLat, widget.destinationLng),
              initialZoom: 16,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.radarflow.app',
              ),

              // Route polyline
              if (routeState is RouteStateNavigating)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: routeState.result.points,
                      strokeWidth: 5,
                      color: AppColors.primary,
                    ),
                  ],
                ),

              // Report markers
              MarkerLayer(
                markers: reports.when(
                  data: (list) => list.map((r) => Marker(
                        point: r.position,
                        width: 36,
                        height: 36,
                        child: RadarMarker(report: r),
                      )).toList(),
                  loading: () => [],
                  error: (_, __) => [],
                ),
              ),

              // User marker
              if (position != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: position,
                      width: 20,
                      height: 20,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Top instruction banner
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _InstructionBanner(routeState: routeState),
          ),

          // Speed HUD
          Positioned(
            bottom: 100,
            left: 16,
            child: SpeedHud(speedMs: speedMs),
          ),

          // Stop navigation button
          Positioned(
            bottom: 100,
            right: 16,
            child: FloatingActionButton.extended(
              heroTag: 'stop_nav',
              backgroundColor: AppColors.danger.withOpacity(0.9),
              onPressed: () {
                ref.read(routeStateProvider.notifier).stopNavigation();
                context.go('/map');
              },
              icon: const Icon(Icons.close, color: Colors.white),
              label: const Text(
                'Stop',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ),

          // Arrival check
          if (position != null && routeState is RouteStateNavigating)
            Builder(builder: (_) {
              final dist = LocationUtils.distanceMetres(
                position,
                LatLng(widget.destinationLat, widget.destinationLng),
              );
              if (dist < 30) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(routeStateProvider.notifier).stopNavigation();
                  context.go('/map');
                });
              }
              return const SizedBox.shrink();
            }),
        ],
      ),
    );
  }
}

class _InstructionBanner extends StatelessWidget {
  const _InstructionBanner({required this.routeState});
  final RouteState routeState;

  @override
  Widget build(BuildContext context) {
    String instruction = 'Route wird berechnet…';
    IconData icon = Icons.arrow_upward;

    if (routeState is RouteStateNavigating) {
      final state = routeState as RouteStateNavigating;
      final step = state.currentStep;
      if (step != null) {
        instruction = step.instruction;
        icon = _maneuverIcon(step.maneuver);
      }
    } else if (routeState is RouteStateArrived) {
      instruction = 'Ziel erreicht!';
      icon = Icons.flag;
    } else if (routeState is RouteStateError) {
      instruction = (routeState as RouteStateError).message;
      icon = Icons.error_outline;
    }

    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 12,
        20,
        16,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryGlow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              instruction,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _maneuverIcon(String maneuver) {
    switch (maneuver) {
      case 'turn-left':
      case 'turn':
        return Icons.turn_left;
      case 'turn-right':
        return Icons.turn_right;
      case 'arrive':
        return Icons.flag;
      case 'depart':
        return Icons.play_arrow;
      case 'roundabout':
        return Icons.roundabout_right;
      default:
        return Icons.arrow_upward;
    }
  }
}
