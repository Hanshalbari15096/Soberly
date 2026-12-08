import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:muktipath/features/trackers/providers/tracker_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<SlipDaysNotifier> notifier() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    return SlipDaysNotifier(prefs);
  }

  group('SlipDaysNotifier', () {
    test('toggling a day marks only that day', () async {
      final n = await notifier();
      final day = DateTime(2026, 12, 6);

      await n.toggle(day);

      expect(n.isSlip(day), isTrue);
      // Neighbouring days must stay unmarked — the day key used to be a
      // constant, which made every day share one slip entry.
      expect(n.isSlip(DateTime(2026, 12, 5)), isFalse);
      expect(n.isSlip(DateTime(2026, 12, 7)), isFalse);
    });

    test('toggling the same day again unmarks it', () async {
      final n = await notifier();
      final day = DateTime(2026, 12, 6);

      await n.toggle(day);
      await n.toggle(day);

      expect(n.isSlip(day), isFalse);
    });

    test('two different days toggle independently', () async {
      final n = await notifier();

      await n.toggle(DateTime(2026, 12, 5));
      await n.toggle(DateTime(2026, 12, 6));

      expect(n.isSlip(DateTime(2026, 12, 5)), isTrue);
      expect(n.isSlip(DateTime(2026, 12, 6)), isTrue);
      expect(n.isSlip(DateTime(2026, 12, 7)), isFalse);
    });

    test('time of day does not change the day key', () async {
      final n = await notifier();

      await n.toggle(DateTime(2026, 12, 6, 23, 59));

      expect(n.isSlip(DateTime(2026, 12, 6, 0, 1)), isTrue);
    });
  });
}
