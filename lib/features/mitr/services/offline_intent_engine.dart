import 'dart:async';

import '../models/intent.dart';
import '../../../core/data/data_loader.dart';

class OfflineIntentEngine implements IntentClassifier {
  OfflineIntentEngine._();

  static final OfflineIntentEngine _instance = OfflineIntentEngine._();
  static OfflineIntentEngine get instance => _instance;

  static const _confidenceThreshold = 0.3;

  Map<String, List<String>> _keywordMap = {};
  Map<String, Map<String, dynamic>> _replyData = {};
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    final loader = DataLoader();

    // Load reply data for keyword extraction
    final replyData = await loader.loadObject(
      'assets/data/mitr_replies.json',
      fallback: {'intents': {}},
    );
    _replyData = Map<String, Map<String, dynamic>>.from(
      replyData['intents'] ?? {},
    );

    // Build keyword map from reply data keys
    _buildKeywordMap();

    _initialized = true;
  }

  void _buildKeywordMap() {
    _keywordMap = {
      Intent.cravingUrge.key: [
        'craving',
        'urge',
        'want to use',
        'need a hit',
        "can't stop thinking",
        'fiending',
        'urge to',
        'desire to',
        'hankering',
        'mujhe craving',
        'craving ho rahi',
        'mana kar raha',
      ],
      Intent.relapseGuilt.key: [
        'slipped',
        'relapsed',
        'messed up',
        'guilty',
        'ashamed',
        'failed',
        'ruined my streak',
        'broke my streak',
        'gave in',
        'relapse',
        'guilt',
        'shame',
        'phisl gaya',
        'toot gaya',
        'guilty feel',
        'sharminda',
      ],
      Intent.boredom.key: [
        'bored',
        'nothing to do',
        'idle',
        'killing time',
        'lonely',
        'bore ho raha',
        'kuch nahi karna',
        'free hoon',
        'time pass',
      ],
      Intent.stress.key: [
        'stressed',
        'anxious',
        'overwhelmed',
        'pressure',
        'panic',
        'tension',
        'stress ho raha',
        'tension me hoon',
        'pressure hai',
        'dar lag raha',
      ],
      Intent.motivation.key: [
        'motivation',
        'inspire',
        'encourage',
        'keep going',
        'why am i doing this',
        'give up',
        'motivate me',
        'hosla',
        'himmat',
        'kyun kar raha',
        'reason',
      ],
      Intent.checkIn.key: [
        'hey',
        'hi',
        'hello',
        'how are you',
        'checking in',
        'just wanted to talk',
        'kaise ho',
        'kya haal',
        'namaste',
        'hello mitra',
      ],
    };
  }

  // Normalize text for matching
  String _normalize(String text, String locale) {
    var normalized = text.toLowerCase().trim();
    // Remove punctuation except apostrophes in contractions
    normalized = normalized.replaceAll(RegExp(r"[^\w\s']"), ' ');
    normalized = normalized.replaceAll(RegExp(r'\s+'), ' ').trim();

    // Basic Hinglish normalization
    if (locale == 'hi') {
      normalized = _normalizeHinglish(normalized);
    }

    return normalized;
  }

  String _normalizeHinglish(String text) {
    // Common Hinglish patterns
    final replacements = {
      'mujhe': 'mujhe',
      'craving': 'craving',
      'ho rahi': 'ho rahi',
      'ho raha': 'ho raha',
      'mana kar raha': 'mana kar raha',
      'craving ho rahi': 'craving ho rahi',
      'mujhe craving': 'mujhe craving',
      'bored': 'bored',
      'stressed': 'stressed',
      'tension': 'tension',
      'guilty': 'guilty',
      'sharminda': 'sharminda',
      'phisl gaya': 'slipped',
      'toot gaya': 'broke streak',
      'mana': 'want',
      'chahiye': 'need',
      'lag rahi': 'feeling',
      'lag raha': 'feeling',
    };

    var result = text;
    for (final entry in replacements.entries) {
      result = result.replaceAll(entry.key, entry.value);
    }
    return result;
  }

  @override
  Future<IntentResult> classify(String text, String locale) async {
    if (!_initialized) await initialize();

    final normalized = _normalize(text, locale);
    final words = normalized.split(' ');

    Map<String, double> scores = {};

    for (final entry in _keywordMap.entries) {
      final intentKey = entry.key;
      final keywords = entry.value;
      double score = 0;
      final matchedKeywords = <String>[];

      for (final keyword in keywords) {
        final kw = keyword.toLowerCase();
        // Phrase match, multiword keywords only. A one-word keyword must match
        // a whole word (below), otherwise 'hi' fires inside 'this' and 'a'
        // fires inside almost everything.
        if (kw.contains(' ') && normalized.contains(kw)) {
          score += kw.split(' ').length * 2.0; // Phrases weighted more
          matchedKeywords.add(keyword);
        }
        // Check for word boundary match
        else if (words.any((w) => w == kw)) {
          score += 1.5;
          matchedKeywords.add(keyword);
        }
        // Partial match, but only between words of 3+ letters: with 1-letter
        // words allowed, every keyword containing 'a' or 'i' gained spurious
        // points and greetings outscored the real signal ('I have a craving'
        // classified as a check-in).
        else if (words.any((w) =>
            w.length >= 3 &&
            kw.length >= 3 &&
            (w.contains(kw) || kw.contains(w)))) {
          score += 0.5;
          matchedKeywords.add(keyword);
        }
      }

      // Length bonus (longer matches are more specific)
      if (matchedKeywords.isNotEmpty) {
        score += matchedKeywords.length * 0.2;
      }

      if (score > 0) {
        scores[intentKey] = score;
      }
    }

    if (scores.isEmpty) {
      return const IntentResult(
        intent: Intent.unknown,
        confidence: 0.0,
        matchedKeywords: [],
      );
    }

    // Find top intent
    final topEntry = scores.entries.reduce(
      (a, b) => a.value >= b.value ? a : b,
    );

    final maxScore = topEntry.value;
    final totalScore = scores.values.fold(0.0, (a, b) => a + b);
    final confidence =
        totalScore > 0 ? (maxScore / totalScore).clamp(0.0, 1.0) : 0.0;

    final intent = intentFromKey(topEntry.key);
    final matched = scores[topEntry.key] != null
        ? _keywordMap[topEntry.key]!
            .where((k) => _containsKeyword(topEntry.key, k))
            .toList()
        : <String>[];

    return IntentResult(
      intent: confidence >= _confidenceThreshold ? intent : Intent.unknown,
      confidence: confidence,
      matchedKeywords: matched,
    );
  }

  bool _containsKeyword(String intentKey, String keyword) {
    // Check if this keyword was likely matched
    return true; // Simplified - in real impl, track actual matches
  }

  // Get a reply for an intent in a locale
  String getReply(Intent intent, String locale) {
    final intentData = _replyData[intent.key];
    if (intentData == null) return _getFallbackReply(locale);

    final replies =
        (intentData[locale] as List?) ?? (intentData['en'] as List?) ?? [];

    if (replies.isEmpty) return _getFallbackReply(locale);

    // Simple round-robin or random selection
    final index = DateTime.now().millisecondsSinceEpoch % replies.length;
    return replies[index] as String;
  }

  String _getFallbackReply(String locale) {
    final fallbackData = _replyData['fallback'];
    if (fallbackData == null) return 'I\'m here with you.';

    final replies =
        (fallbackData[locale] as List?) ?? (fallbackData['en'] as List?) ?? [];

    if (replies.isEmpty) return 'I\'m here with you.';

    final index = DateTime.now().millisecondsSinceEpoch % replies.length;
    return replies[index] as String;
  }
}
