import 'dart:async';

import '../models/intent.dart';
import '../models/mitr_context.dart';
import '../../../core/data/data_loader.dart';
import 'personal_answer_engine.dart';

class OfflineIntentEngine implements IntentClassifier {
  OfflineIntentEngine._();

  static final OfflineIntentEngine _instance = OfflineIntentEngine._();
  static OfflineIntentEngine get instance => _instance;

  static const _confidenceThreshold = 0.3;

  Map<String, List<String>> _keywordMap = {};
  Map<String, Map<String, dynamic>> _replyData = {};
  Map<String, dynamic> _fallbackData = {};
  PersonalAnswerEngine? _personalAnswers;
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

    // The generic fallback and the "answer my own numbers" templates live
    // beside the intents, not inside them.
    final fallback = replyData['fallback'];
    _fallbackData = fallback is Map ? Map<String, dynamic>.from(fallback) : {};
    final personal = replyData['personal'];
    _personalAnswers = PersonalAnswerEngine(
      personal is Map
          ? personal.map(
              (key, value) => MapEntry(
                '$key',
                value is Map ? Map<String, dynamic>.from(value) : {},
              ),
            )
          : const {},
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
      Intent.sleep.key: [
        'sleep',
        'sleeping',
        'insomnia',
        "can't sleep",
        'cant sleep',
        'awake',
        'sleepless',
        'neend nahi',
        'so nahi',
        'नींद',
        'जाग',
      ],
      Intent.loneliness.key: [
        'lonely',
        'alone',
        'isolated',
        'no one',
        'nobody',
        'by myself',
        'akela',
        'akeli',
        'अकेला',
        'अकेली',
        'कोई नहीं',
      ],
      Intent.anger.key: [
        'angry',
        'anger',
        'furious',
        'rage',
        'mad at',
        'gussa',
        'गुस्सा',
        'क्रोध',
      ],
      Intent.family.key: [
        'father',
        'mother',
        'parents',
        'family',
        'wife',
        'husband',
        'brother',
        'sister',
        'papa',
        'mummy',
        'pita',
        'parivar',
        'परिवार',
        'पिता',
        'माँ',
        'मां',
        'पत्नी',
        'पति',
        'भाई',
        'बहन',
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
    // Unicode-aware: `\w` is ASCII-only in Dart, which stripped every
    // Devanagari keyword ('नींद', 'गुस्सा') before it could be matched.
    // `\p{M}` is required because Hindi vowel signs are combining marks.
    normalized = normalized.replaceAll(
      RegExp(r"[^\p{L}\p{M}\p{N}\s']", unicode: true),
      ' ',
    );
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
    final matchedByIntent = <String, List<String>>{};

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
        // Partial match, but only when the *word* contains the keyword: the
        // reverse direction let short words match any longer keyword that
        // happened to contain them ('the' inside 'mother', 'and' inside
        // 'husband'), which quietly invented intents. Words and keywords must
        // also be 3+ letters so 'a' or 'hi' cannot fire inside everything.
        else if (words.any((w) =>
            w.length >= 3 && kw.length >= 3 && w.contains(kw))) {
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
        matchedByIntent[intentKey] = matchedKeywords;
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

    return IntentResult(
      intent: confidence >= _confidenceThreshold ? intent : Intent.unknown,
      confidence: confidence,
      matchedKeywords: matchedByIntent[topEntry.key] ?? const [],
    );
  }

  /// Answers a question about the user's own progress, or returns null.
  ///
  /// Runs before intent classification: "how many days is my streak" is not a
  /// support intent, it is a question with a factual answer on this device.
  String? getPersonalAnswer(
    String text,
    String locale,
    MitrContextSnapshot context,
  ) {
    return _personalAnswers?.answer(text, locale, context);
  }

  /// Get a reply for an intent in a locale.
  ///
  /// [turn] is how many times this intent has already been answered in the
  /// conversation. Variants are ordered acknowledge -> technique -> question,
  /// so passing the turn makes Mitr escalate instead of repeating itself.
  String getReply(Intent intent, String locale, {int turn = 0}) {
    final intentData = _replyData[intent.key];
    if (intentData == null) return _getFallbackReply(locale);

    final replies =
        (intentData[locale] as List?) ?? (intentData['en'] as List?) ?? [];

    if (replies.isEmpty) return _getFallbackReply(locale);

    final safeTurn = turn < 0 ? 0 : turn;
    final index = safeTurn % replies.length;
    return replies[index] as String;
  }

  String _getFallbackReply(String locale) {
    final replies =
        (_fallbackData[locale] as List?) ?? (_fallbackData['en'] as List?) ?? [];

    if (replies.isEmpty) return 'I\'m here with you.';

    final index = DateTime.now().millisecondsSinceEpoch % replies.length;
    return replies[index] as String;
  }
}
