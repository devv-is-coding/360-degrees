import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_provider.g.dart';

/// Today on this device's own calendar. A provider so tests can choose the day.
@riverpod
CalendarDate today(Ref ref) => CalendarDate.fromDateTime(DateTime.now());
