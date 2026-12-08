import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:muktipath/features/assessment/services/assist_scorer.dart';

/// Bands shipped in ssets/data/who_assist.json.
List<dynamic> _bundledBands() {
  final raw = File('assets/data/who_assist.json').readAsStringSync();
  final json = jsonDecode(raw) as Map<String, dynamic>;
  return (json['scoring'] as Map<String, dynamic>)['bands'] as List<dynamic>;
}

void main() {
  group('AssistScorer.score', () {
    test('sums every answered option', () {
      expect(AssistScorer.score({1: 3, 2: 2, 3: 0, 4: 1}), 6);
    });

    test('is zero when nothing was answered', () {
      expect(AssistScorer.score({}), 0);
    });

    test('counts an explicit zero answer', () {
      expect(AssistScorer.score({1: 0, 2: 0}), 0);
    });
  });

  group('AssistScorer.bandFor', () {
    final bands = _bundledBands();

    test('maps boundary scores to the documented band', () {
      // Boundaries follow the bundled draft demo bands (8 questions, max 24).
      expect(AssistScorer.bandFor(0, bands)['tone'], 'low');
      expect(AssistScorer.bandFor(4, bands)['tone'], 'low');
      expect(AssistScorer.bandFor(5, bands)['tone'], 'moderate');
      expect(AssistScorer.bandFor(11, bands)['tone'], 'moderate');
      expect(AssistScorer.bandFor(12, bands)['tone'], 'high');
      expect(AssistScorer.bandFor(17, bands)['tone'], 'high');
      expect(AssistScorer.bandFor(18, bands)['tone'], 'dependence');
      expect(AssistScorer.bandFor(24, bands)['tone'], 'dependence');
    });

    test('falls back to a low-tone band when no range matches', () {
      expect(AssistScorer.bandFor(9999, bands)['tone'], 'low');
      expect(AssistScorer.bandFor(9999, bands)['label_en'], 'Unknown');
    });

    test('ignores malformed band entries instead of throwing', () {
      final band = AssistScorer.bandFor(3, [
        'not a map',
        {'min': 0, 'max': 4, 'tone': 'low', 'label_en': 'Low risk'},
      ]);
      expect(band['tone'], 'low');
    });

    test('handles an empty band list', () {
      expect(AssistScorer.bandFor(10, const [])['label_en'], 'Unknown');
    });
  });

  group('AssistScorer.evaluate', () {
    test('combines score and band', () {
      final result = AssistScorer.evaluate(
        answers: {1: 3, 2: 3, 3: 3, 4: 3, 5: 3, 6: 3, 7: 2},
        bands: _bundledBands(),
      );
      expect(result.score, 20);
      expect(result.band['tone'], 'dependence');
    });

    test('max demo subset score maps to the top bundled band', () {
      // 8 questions x max option 3 = 24. The bundled draft bands cover 0-24.
      final result = AssistScorer.evaluate(
        answers: {for (var i = 1; i <= 8; i++) i: 3},
        bands: _bundledBands(),
      );
      expect(result.score, 24);
      expect(result.band['tone'], 'dependence');
    });
  });
}
