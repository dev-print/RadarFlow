import 'dart:math' as math;
import 'package:latlong2/latlong.dart';

class LocationUtils {
  LocationUtils._();

  static const double _earthRadius = 6371000; // metres

  /// Haversine formula — distance in metres between two coords.
  static double distanceMetres(LatLng a, LatLng b) {
    final lat1 = _toRad(a.latitude);
    final lat2 = _toRad(b.latitude);
    final dLat = _toRad(b.latitude - a.latitude);
    final dLng = _toRad(b.longitude - a.longitude);

    final h = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return 2 * _earthRadius * math.asin(math.sqrt(h));
  }

  /// Bearing in degrees (0–360) from [a] to [b].
  static double bearingDegrees(LatLng a, LatLng b) {
    final lat1 = _toRad(a.latitude);
    final lat2 = _toRad(b.latitude);
    final dLng = _toRad(b.longitude - a.longitude);

    final y = math.sin(dLng) * math.cos(lat2);
    final x =
        math.cos(lat1) * math.sin(lat2) - math.sin(lat1) * math.cos(lat2) * math.cos(dLng);
    final bearing = math.atan2(y, x) * 180 / math.pi;
    return (bearing + 360) % 360;
  }

  /// Human-readable distance string.
  static String formatDistance(double metres) {
    if (metres < 1000) {
      return '${metres.toStringAsFixed(0)} m';
    }
    return '${(metres / 1000).toStringAsFixed(1)} km';
  }

  /// Bounding box around [center] with [radiusMetres].
  static ({double minLat, double maxLat, double minLng, double maxLng}) boundingBox(
    LatLng center,
    double radiusMetres,
  ) {
    final latDelta = (radiusMetres / _earthRadius) * (180 / math.pi);
    final lngDelta = latDelta / math.cos(_toRad(center.latitude));
    return (
      minLat: center.latitude - latDelta,
      maxLat: center.latitude + latDelta,
      minLng: center.longitude - lngDelta,
      maxLng: center.longitude + lngDelta,
    );
  }

  static double _toRad(double degrees) => degrees * math.pi / 180;
}
