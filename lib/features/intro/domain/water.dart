import 'dart:math';

/// How high the calm sea lifts a boat at ([x], [z]), [seconds] into the opening animation.
double waterHeight(double x, double z, double seconds) =>
    0.045 * sin(1.3 * x + 0.7 * z + 2.6 * seconds) +
    0.03 * sin(-0.9 * x + 1.7 * z + 3.5 * seconds + 1.3);
