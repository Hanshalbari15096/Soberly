import 'package:flutter_test/flutter_test.dart';
import 'package:muktipath/features/mitr/models/intent.dart';

void main() {
  test('intent keys round-trip to the same intent', () {
    for (final intent in Intent.values) {
      expect(intentFromKey(intent.key), intent);
    }
  });
}
