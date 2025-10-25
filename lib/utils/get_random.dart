import 'dart:math';

/// Returns a random double between [min] and [max].
double getRandomDouble({
  required double max,
  double min = 0
}) {
  if (min > max) {
    throw ArgumentError('min must be <= max');
  }
  final rnd = Random();
  
  return min + rnd.nextDouble() * (max - min);
}
