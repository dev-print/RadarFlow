class SpeedUtils {
  SpeedUtils._();

  static double msToKmh(double ms) => ms * 3.6;
  static double msToMph(double ms) => ms * 2.23694;
  static double kmhToMs(double kmh) => kmh / 3.6;

  static String format(double ms, {bool useMph = false}) {
    final value = useMph ? msToMph(ms) : msToKmh(ms);
    return value.toStringAsFixed(0);
  }

  static bool isOverLimit(double speedMs, int limitKmh) {
    return msToKmh(speedMs) > limitKmh + 2; // 2 km/h tolerance
  }
}
