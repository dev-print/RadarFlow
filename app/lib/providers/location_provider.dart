import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../data/services/location_service.dart';

final locationServiceProvider = Provider<LocationService>((ref) => LocationService());

final locationPermissionProvider = FutureProvider<bool>((ref) {
  return ref.read(locationServiceProvider).requestPermission();
});

final positionStreamProvider = StreamProvider<Position>((ref) {
  return ref.watch(locationServiceProvider).positionStream;
});

final currentPositionProvider = Provider<Position?>((ref) {
  return ref.watch(positionStreamProvider).value;
});

final currentLatLngProvider = Provider<LatLng?>((ref) {
  final pos = ref.watch(currentPositionProvider);
  if (pos == null) return null;
  return LatLng(pos.latitude, pos.longitude);
});

final currentSpeedMsProvider = Provider<double>((ref) {
  final pos = ref.watch(currentPositionProvider);
  if (pos == null || pos.speed < 0) return 0;
  return pos.speed;
});
