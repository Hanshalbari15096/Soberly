import 'package:flutter_test/flutter_test.dart';

import 'package:muktipath/features/mitr/models/intent.dart';
import 'package:muktipath/features/mitr/services/offline_intent_engine.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await OfflineIntentEngine.instance.initialize();
  });

  final engine = OfflineIntentEngine.instance;

  test('a plain craving statement is craving, not a check-in', () async {
    // Regression: single-letter partial matches ('a', 'i') used to inflate
    // the check-in keywords until they outscored 'craving' itself.
    final result = await engine.classify('I have a craving', 'en');
    expect(result.intent, Intent.cravingUrge);
    expect(result.isConfident, isTrue);
  });

  test('a greeting on its own is still a check-in', () async {
    final result = await engine.classify('hi', 'en');
    expect(result.intent, Intent.checkIn);
  });

  test('stress words classify as stress', () async {
    final result = await engine.classify('I feel so stressed', 'en');
    expect(result.intent, Intent.stress);
  });

  test('boredom words classify as boredom', () async {
    final result = await engine.classify("I'm bored, nothing to do", 'en');
    expect(result.intent, Intent.boredom);
  });
}
