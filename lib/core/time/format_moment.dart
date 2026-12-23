import 'package:intl/intl.dart';

/// A moment on this device's own clock, e.g. `23 Dec 2026, 8:00 PM`.
String formatMoment(DateTime moment, String locale) =>
    DateFormat('d MMM y, h:mm a', locale).format(moment.toLocal());

/// The day of a moment on this device's own clock, e.g. `23 Dec 2026`.
String formatDay(DateTime moment, String locale) =>
    DateFormat('d MMM y', locale).format(moment.toLocal());
