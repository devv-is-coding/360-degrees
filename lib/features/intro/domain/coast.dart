import 'dart:math';

/// Where the land ends at [z]: the beach is before it along x, the sea after it.
double coastAt(double z) => 7.6 + 0.4 * sin(0.7 * z) + 0.16 * sin(1.9 * z + 1);
