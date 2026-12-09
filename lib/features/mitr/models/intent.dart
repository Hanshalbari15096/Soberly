enum Intent {
  cravingUrge,
  relapseGuilt,
  boredom,
  stress,
  motivation,
  checkIn,
  sleep,
  loneliness,
  anger,
  family,
  unknown,
}

extension IntentExtension on Intent {
  String get key => switch (this) {
    Intent.cravingUrge => 'craving_urge',
    Intent.relapseGuilt => 'relapse_guilt',
    Intent.boredom => 'boredom',
    Intent.stress => 'stress',
    Intent.motivation => 'motivation',
    Intent.checkIn => 'check_in',
    Intent.sleep => 'sleep',
    Intent.loneliness => 'loneliness',
    Intent.anger => 'anger',
    Intent.family => 'family',
    Intent.unknown => 'unknown',
  };
}

Intent intentFromKey(String key) => switch (key) {
  'craving_urge' => Intent.cravingUrge,
  'relapse_guilt' => Intent.relapseGuilt,
  'boredom' => Intent.boredom,
  'stress' => Intent.stress,
  'motivation' => Intent.motivation,
  'check_in' => Intent.checkIn,
  'sleep' => Intent.sleep,
  'loneliness' => Intent.loneliness,
  'anger' => Intent.anger,
  'family' => Intent.family,
  _ => Intent.unknown,
};

class IntentResult {
  const IntentResult({
    required this.intent,
    required this.confidence,
    required this.matchedKeywords,
  });

  final Intent intent;
  final double confidence; // 0.0 - 1.0
  final List<String> matchedKeywords;

  bool get isConfident => confidence >= 0.3;
}

abstract class IntentClassifier {
  Future<IntentResult> classify(String text, String locale);
}
