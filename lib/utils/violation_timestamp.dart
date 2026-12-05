import 'package:intl/intl.dart';

/// Formats the capture instant in Taiwan time on every device.
String formatViolationTimestamp(Object? value, String locale) {
  final raw = value?.toString().trim() ?? '';
  final instant = DateTime.tryParse(raw);
  if (instant == null || !instant.isUtc) return raw;

  final taipei = instant.add(const Duration(hours: 8));
  final format = DateFormat.yMMMd(locale).add_Hms();
  if (taipei.millisecond != 0) format.addPattern('SSS', '.');
  final zone = locale.startsWith('zh')
      ? '台北時間（UTC+08:00）'
      : 'Asia/Taipei (UTC+08:00)';
  return '${format.format(taipei)} $zone';
}
