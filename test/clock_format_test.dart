import 'package:code_zone/core/utils/clock_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('short videos show minutes and seconds', () {
    expect(formatClock(const Duration(minutes: 3, seconds: 24)), '03:24');
    expect(formatClock(Duration.zero), '00:00');
  });

  test('long videos show hours too', () {
    expect(
      formatClock(const Duration(hours: 1, minutes: 3, seconds: 4)),
      '1:03:04',
    );
  });

  test('a negative duration is shown as zero', () {
    expect(formatClock(const Duration(seconds: -5)), '00:00');
  });
}
