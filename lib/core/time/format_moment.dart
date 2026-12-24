import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart' show DateUtils;

/// A moment on this device's own clock, e.g. `23 Dec 2026, 8:00 PM`.
String formatMoment(DateTime moment, String locale) =>
    DateFormat('d MMM y, h:mm a', locale).format(moment.toLocal());

/// The day of a moment on this device's own clock, e.g. `23 Dec 2026`.
String formatDay(DateTime moment, String locale) =>
    DateFormat('d MMM y', locale).format(moment.toLocal());

/// [moment] as [formatMoment], or only its time when it is on the same day as [now].
String formatRecent(DateTime moment, DateTime now, String locale) =>
    DateUtils.isSameDay(moment.toLocal(), now.toLocal())
    ? DateFormat('h:mm a', locale).format(moment.toLocal())
    : formatMoment(moment, locale);
