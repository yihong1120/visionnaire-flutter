import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:visionnaire/utils/violation_timestamp.dart';

void main() {
  setUpAll(initializeDateFormatting);

  test('shows the same Taipei date and time for equivalent instants', () {
    for (final value in [
      '2026-12-04T16:01:02.005Z',
      '2026-12-05T00:01:02.005+08:00',
      '2026-12-04T08:01:02.005-08:00',
    ]) {
      expect(
        formatViolationTimestamp(value, 'zh_TW'),
        '2026年12月5日 00:01:02.005 台北時間（UTC+08:00）',
      );
    }
    expect(
      formatViolationTimestamp('2026-12-05T03:16:23Z', 'fr'),
      endsWith('11:16:23 Asia/Taipei (UTC+08:00)'),
    );
  });

  test('keeps empty and ambiguous legacy values displayable', () {
    for (final value in [null, 'ancien relevé', '2026-12-05 11:16:23']) {
      expect(formatViolationTimestamp(value, 'fr'), value ?? '');
    }
  });
}
