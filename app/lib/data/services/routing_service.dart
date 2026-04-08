import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class RouteStep {
  const RouteStep({
    required this.instruction,
    required this.distance,
    required this.duration,
    required this.maneuver,
  });

  final String instruction;
  final double distance; // metres
  final double duration; // seconds
  final String maneuver; // "turn-right", "turn-left", "straight", etc.
}

class RouteResult {
  const RouteResult({
    required this.points,
    required this.steps,
    required this.totalDistance,
    required this.totalDuration,
  });

  final List<LatLng> points;
  final List<RouteStep> steps;
  final double totalDistance;
  final double totalDuration;
}

class RoutingService {
  static const String _osrmBase = 'https://router.project-osrm.org/route/v1/driving';

  Future<RouteResult?> getRoute({
    required LatLng origin,
    required LatLng destination,
  }) async {
    final url = Uri.parse(
      '$_osrmBase/${origin.longitude},${origin.latitude};'
      '${destination.longitude},${destination.latitude}'
      '?overview=full&geometries=geojson&steps=true&annotations=false',
    );

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data['code'] != 'Ok') return null;

      final route = (data['routes'] as List).first as Map<String, dynamic>;
      final geometry = route['geometry'] as Map<String, dynamic>;
      final coordinates = (geometry['coordinates'] as List)
          .map((c) => LatLng((c[1] as num).toDouble(), (c[0] as num).toDouble()))
          .toList();

      final legs = (route['legs'] as List).first as Map<String, dynamic>;
      final steps = (legs['steps'] as List).map((s) {
        final step = s as Map<String, dynamic>;
        final maneuver = step['maneuver'] as Map<String, dynamic>;
        return RouteStep(
          instruction: _buildInstruction(maneuver),
          distance: (step['distance'] as num).toDouble(),
          duration: (step['duration'] as num).toDouble(),
          maneuver: maneuver['type'] as String? ?? 'straight',
        );
      }).toList();

      return RouteResult(
        points: coordinates,
        steps: steps,
        totalDistance: (route['distance'] as num).toDouble(),
        totalDuration: (route['duration'] as num).toDouble(),
      );
    } catch (_) {
      return null;
    }
  }

  String _buildInstruction(Map<String, dynamic> maneuver) {
    final type = maneuver['type'] as String? ?? '';
    final modifier = maneuver['modifier'] as String? ?? '';

    switch (type) {
      case 'turn':
        switch (modifier) {
          case 'left':
            return 'Links abbiegen';
          case 'right':
            return 'Rechts abbiegen';
          case 'slight left':
            return 'Leicht links abbiegen';
          case 'slight right':
            return 'Leicht rechts abbiegen';
          case 'sharp left':
            return 'Scharf links abbiegen';
          case 'sharp right':
            return 'Scharf rechts abbiegen';
          default:
            return 'Geradeaus';
        }
      case 'depart':
        return 'Route beginnen';
      case 'arrive':
        return 'Ziel erreicht';
      case 'roundabout':
        return 'Kreisverkehr';
      case 'merge':
        return 'Einfahren';
      default:
        return 'Geradeaus fahren';
    }
  }
}
