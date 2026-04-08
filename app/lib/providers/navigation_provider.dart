import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import '../data/models/route_state.dart';
import '../data/services/routing_service.dart';

final routingServiceProvider = Provider<RoutingService>((ref) => RoutingService());

final routeStateProvider =
    StateNotifierProvider<RouteStateNotifier, RouteState>((ref) {
  return RouteStateNotifier(ref.watch(routingServiceProvider));
});

class RouteStateNotifier extends StateNotifier<RouteState> {
  RouteStateNotifier(this._routingService) : super(const RouteState.idle());

  final RoutingService _routingService;

  Future<void> startNavigation({
    required LatLng origin,
    required LatLng destination,
    required String destinationName,
  }) async {
    state = const RouteState.loading();
    final result = await _routingService.getRoute(
      origin: origin,
      destination: destination,
    );
    if (result == null) {
      state = const RouteState.error('Route konnte nicht berechnet werden.');
      return;
    }
    state = RouteState.navigating(
      result: result,
      destination: destination,
      destinationName: destinationName,
      currentStepIndex: 0,
    );
  }

  void stopNavigation() {
    state = const RouteState.idle();
  }

  void advanceStep() {
    final current = state;
    if (current is! RouteStateNavigating) return;
    final next = current.currentStepIndex + 1;
    if (next >= current.result.steps.length) {
      state = const RouteState.arrived();
      return;
    }
    state = current.copyWith(currentStepIndex: next);
  }
}
