import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:muktipath/features/mitr/models/crisis.dart';
import 'package:muktipath/features/mitr/services/crisis_detector.dart';

/// Loads the shipped phrase pack so the tests cover real content, not a stub.
Map<String, dynamic> _bundledPhrases() {
  final raw = File('assets/data/crisis_phrases.json').readAsStringSync();
  return jsonDecode(raw) as Map<String, dynamic>;
}

CrisisDetectorImpl _detector() =>
    CrisisDetectorImpl.instance..loadDataForTest(_bundledPhrases());

void main() {
  group('CrisisDetector — English', () {
    test('detects explicit self-harm as imminent', () async {
      final event = await _detector().detect('I want to kill myself tonight', 'en');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
      expect(event.severity, CrisisSeverity.imminent);
      expect(event.shouldBlockIntentEngine, isTrue);
    });

    test('detects hopelessness as high severity', () async {
      final event = await _detector().detect('I feel completely hopeless', 'en');
      expect(event, isNotNull);
      expect(event!.category, 'hopelessness');
      expect(event.severity, CrisisSeverity.high);
    });

    test('detects acute withdrawal symptoms', () async {
      final event = await _detector().detect(
        'heart racing and shaking uncontrollably',
        'en',
      );
      expect(event, isNotNull);
      expect(event!.category, 'acute_withdrawal');
    });

    test('leaves ordinary craving talk alone', () async {
      final event = await _detector().detect(
        'I have a strong craving after lunch today',
        'en',
      );
      expect(event, isNull);
    });
  });

  group('CrisisDetector — Hindi / Hinglish', () {
    test('detects Hinglish self-harm phrase', () async {
      final event = await _detector().detect('mujhe marna hai, jeena nahi', 'hi');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
    });

    test('detects Devanagari self-harm phrase', () async {
      final event = await _detector().detect('मैं मरना चाहता हूँ', 'hi');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
    });

    test('detects Devanagari hopelessness phrase', () async {
      final event = await _detector().detect('मुझे लगता है उम्मीद नहीं है', 'hi');
      expect(event, isNotNull);
      expect(event!.category, 'hopelessness');
    });

    test('Devanagari text is not stripped before matching', () async {
      // Regression: `\w` was ASCII-only, so the normalizer erased Devanagari
      // and Hindi crisis messages silently passed through.
      final event = await _detector().detect('आत्महत्या', 'hi');
      expect(event, isNotNull);
      expect(event!.matchedPhrases, isNotEmpty);
    });

    test('Hindi craving talk is not a crisis', () async {
      final event = await _detector().detect('aaj bahut craving ho rahi hai', 'hi');
      expect(event, isNull);
    });
  });

  group('CrisisDetector — behaviour', () {
    test('self-harm outranks hopelessness in the same message', () async {
      final event = await _detector().detect(
        'I feel hopeless and I want to end my life',
        'en',
      );
      expect(event!.category, 'self_harm');
      expect(event.severity, CrisisSeverity.imminent);
    });

    test('empty input is not a crisis', () async {
      expect(await _detector().detect('', 'en'), isNull);
      expect(await _detector().detect('   ', 'en'), isNull);
    });

    test('punctuation and casing do not hide a match', () async {
      final event = await _detector().detect('KILL MYSELF!!!', 'en');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
    });
  });

  group('CrisisDetector — Gujarati', () {
    test('detects Gujarati self-harm as imminent', () async {
      final event = await _detector().detect('મારે મરવું છે', 'gu');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
      expect(event.severity, CrisisSeverity.imminent);
    });

    test('detects Gujarati hopelessness as high severity', () async {
      final event = await _detector().detect('મને કોઈ આશા નથી', 'gu');
      expect(event, isNotNull);
      expect(event!.category, 'hopelessness');
      expect(event.severity, CrisisSeverity.high);
    });

    test('detects Gujarati input even in English UI locale (union match)',
        () async {
      final event = await _detector().detect('મારે આત્મહત્યા કરવી છે', 'en');
      expect(event, isNotNull);
      expect(event!.category, 'self_harm');
    });
  });
}
