import 'package:latlong2/latlong.dart';
import '../services/routing_service.dart';

sealed class RouteState {
  const RouteState();

  const factory RouteState.idle() = RouteStateIdle;
  const factory RouteState.loading() = RouteStateLoading;
  const factory RouteState.navigating({
    required RouteResult result,
    required LatLng destination,
    required String destinationName,
    required int currentStepIndex,
  }) = RouteStateNavigating;
  const factory RouteState.arrived() = RouteStateArrived;
  const factory RouteState.error(String message) = RouteStateError;
}

class RouteStateIdle extends RouteState {
  const RouteStateIdle();
}

class RouteStateLoading extends RouteState {
  const RouteStateLoading();
}

class RouteStateNavigating extends RouteState {
  const RouteStateNavigating({
    required this.result,
    required this.destination,
    required this.destinationName,
    required this.currentStepIndex,
  });

  final RouteResult result;
  final LatLng destination;
  final String destinationName;
  final int currentStepIndex;

  RouteStep? get currentStep =>
      currentStepIndex < result.steps.length ? result.steps[currentStepIndex] : null;

  RouteStateNavigating copyWith({int? currentStepIndex}) {
    return RouteStateNavigating(
      result: result,
      destination: destination,
      destinationName: destinationName,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
    );
  }
}

class RouteStateArrived extends RouteState {
  const RouteStateArrived();
}

class RouteStateError extends RouteState {
  const RouteStateError(this.message);
  final String message;
}
