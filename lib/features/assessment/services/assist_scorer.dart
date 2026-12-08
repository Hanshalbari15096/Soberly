import 'package:flutter/foundation.dart';

/// Result of scoring the WHO ASSIST demo subset.
@immutable
class AssistResult {
  const AssistResult({required this.score, required this.band});

  final int score;
  final Map<String, dynamic> band;
}

/// Pure, UI-free scoring for the WHO ASSIST assessment.
///
/// Kept separate from [AssessmentScreen] so the arithmetic and band lookup can
/// be unit-tested without pumping widgets.
class AssistScorer {
  const AssistScorer._();

  /// Sum of the selected options (each 0..3) across all answered questions.
  static int score(Map<int, int> answers) =>
      answers.values.fold(0, (sum, value) => sum + value);

  /// Finds the band whose inclusive `[min, max]` range contains [total].
  ///
  /// Falls back to an "Unknown" low-tone band when the data is missing or no
  /// range matches, so a malformed content pack can never crash the results
  /// screen.
  static Map<String, dynamic> bandFor(int total, List<dynamic> bands) {
    for (final band in bands) {
      if (band is! Map) continue;
      final min = (band['min'] as int?) ?? 0;
      final max = (band['max'] as int?) ?? 999;
      if (total >= min && total <= max) {
        return Map<String, dynamic>.from(band);
      }
    }
    return {'label_en': 'Unknown', 'tone': 'low'};
  }

  static AssistResult evaluate({
    required Map<int, int> answers,
    required List<dynamic> bands,
  }) {
    final total = score(answers);
    return AssistResult(score: total, band: bandFor(total, bands));
  }
}
