// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:master_utility/src/date_time_helper.dart';

void main() {
  group('DateTimeExtension.toDateTimeString', () {
    test('formats a morning time as ISO-8601 local date-time', () {
      expect(
        DateTime(2020, 4, 3, 11, 57).toDateTimeString(),
        '2020-04-03T11:57:00',
      );
    });

    test('keeps the 24-hour clock for afternoon times', () {
      expect(
        DateTime(2020, 4, 3, 15, 57, 9).toDateTimeString(),
        '2020-04-03T15:57:09',
      );
    });

    test('formats midnight as 00, not 12', () {
      expect(
        DateTime(2020, 4, 3).toDateTimeString(),
        '2020-04-03T00:00:00',
      );
    });

    test('round-trips through DateTime.parse', () {
      final DateTime value = DateTime(2024, 12, 31, 23, 59, 59);
      expect(DateTime.parse(value.toDateTimeString()), value);
    });
  });

  group('DateTimeExtension.toCustomFormatter', () {
    final DateTime value = DateTime(2020, 4, 3, 15, 57, 9);

    test('falls back to the ISO-8601 layout without formatter or format', () {
      expect(value.toCustomFormatter(), '2020-04-03T15:57:09');
    });

    test('uses customFormat when no formatter is given', () {
      expect(value.toCustomFormatter(customFormat: 'dd/MM/yyyy'), '03/04/2020');
    });

    test('named formatters are unchanged', () {
      expect(
        value.toCustomFormatter(formatter: DateTimeFormatter.DDMMYYYY),
        '03-04-2020',
      );
      expect(
        value.toCustomFormatter(formatter: DateTimeFormatter.DDMMMYYYY),
        '03-Apr-2020',
      );
      expect(
        value.toCustomFormatter(formatter: DateTimeFormatter.HOUR24_MINUTE),
        '15:57',
      );
    });
  });

  group('DateTimeHelper.getDateTimeFromTimeStamp', () {
    test('interprets the timestamp as seconds since epoch', () {
      expect(
        DateTimeHelper.getDateTimeFromTimeStamp(givenTimeStamp: 1585915020),
        DateTime.fromMillisecondsSinceEpoch(1585915020 * 1000),
      );
    });
  });
}
