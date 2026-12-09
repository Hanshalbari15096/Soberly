import '../models/mitr_context.dart';

/// Which of the user's own numbers a message is asking about.
enum PersonalTopic { streak, money, cravings, plan, summary }

/// Answers questions about the user's *own* progress using the local snapshot.
///
/// This runs entirely offline and is deliberately conservative: a topic keyword
/// alone is not enough, the message must also look like a question (a question
/// mark, a question word, or a possessive like "my streak"). Without that guard
/// "I have a craving" would be answered with a craving *count* instead of
/// support.
class PersonalAnswerEngine {
  PersonalAnswerEngine(this._templates);

  final Map<String, Map<String, dynamic>> _templates;

  static const Map<PersonalTopic, List<String>> _topicKeywords = {
    PersonalTopic.streak: [
      'streak',
      'clean days',
      'days clean',
      'how many days',
      'how long',
      'days sober',
      'my streak',
      'kitne din',
      'kitna din',
      'din se',
      'सिलसिला',
      'कितने दिन',
      'कितना दिन',
      'दिन से',
    ],
    PersonalTopic.money: [
      'money',
      'saved',
      'saving',
      'rupees',
      'paisa',
      'paise',
      'bacha',
      'bachaye',
      'बचत',
      'पैसा',
      'पैसे',
      'रुपये',
      'बचाए',
    ],
    PersonalTopic.cravings: [
      'cravings today',
      'craving count',
      'how many cravings',
      'cravings logged',
      'kitni craving',
      'aaj ki craving',
      'आज लालसा',
      'कितनी लालसा',
      'लालसा दर्ज',
    ],
    PersonalTopic.plan: [
      'action plan',
      'my plan',
      'goals',
      'goal',
      'targets',
      'योजना',
      'कार्ययोजना',
      'लक्ष्य',
    ],
    PersonalTopic.summary: [
      'how am i doing',
      'how am i',
      'my progress',
      'progress',
      'overall',
      'summary',
      'kaisa chal raha',
      'kaisi chal rahi',
      'कैसा चल रहा',
      'कैसी चल रही',
      'प्रगति',
      'सारांश',
    ],
  };

  static const Set<String> _questionWords = {
    'how',
    'what',
    'when',
    'which',
    'where',
    'kitne',
    'kitna',
    'kitni',
    'kaise',
    'kaisa',
    'kaisi',
    'kab',
    'kya',
    'कितने',
    'कितना',
    'कितनी',
    'कैसे',
    'कैसा',
    'कैसी',
    'क्या',
    'कब',
    'कौन',
  };

  static const Set<String> _possessives = {
    'my streak',
    'my progress',
    'my plan',
    'mera',
    'meri',
    'मेरा',
    'मेरी',
  };

  /// Returns a ready-to-show reply, or `null` when the message is not a
  /// question about the user's own numbers.
  String? answer(
    String text,
    String locale,
    MitrContextSnapshot context,
  ) {
    final normalized = _normalize(text);
    if (normalized.isEmpty) return null;
    if (!_looksLikeQuestion(normalized)) return null;

    final topic = _detectTopic(normalized);
    if (topic == null) return null;

    final templateKey = _templateKeyFor(topic, context);
    if (templateKey == null) return null;

    final candidates = _templatesFor(templateKey, locale)
        .where((template) => _isSatisfiable(template, context))
        .toList();
    if (candidates.isEmpty) return null;

    return _render(candidates.first, context);
  }

  String _normalize(String text) {
    var normalized = text.toLowerCase().trim();
    // Unicode-aware: `\w` alone is ASCII-only in Dart and would delete every
    // Devanagari character. `\p{M}` matters too — Hindi vowel signs (matras)
    // are combining marks, not letters, so `\p{L}` alone turns 'सिलसिला'
    // into 'स लस ल' and no Hindi keyword can ever match.
    normalized = normalized.replaceAll(
      RegExp(r"[^\p{L}\p{M}\p{N}\s'?]", unicode: true),
      ' ',
    );
    return normalized.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  bool _looksLikeQuestion(String normalized) {
    if (normalized.contains('?')) return true;
    final words = normalized.split(' ');
    if (words.any(_questionWords.contains)) return true;
    return _possessives.any(normalized.contains);
  }

  PersonalTopic? _detectTopic(String normalized) {
    // Specific topics win over the broad "progress" catch-all, so "how many
    // days is my streak" answers with the streak, not a generic summary.
    for (final topic in const [
      PersonalTopic.streak,
      PersonalTopic.money,
      PersonalTopic.cravings,
      PersonalTopic.plan,
      PersonalTopic.summary,
    ]) {
      final keywords = _topicKeywords[topic]!;
      if (keywords.any(normalized.contains)) return topic;
    }
    return null;
  }

  /// The template bucket to read, or null when the topic cannot be answered.
  String? _templateKeyFor(PersonalTopic topic, MitrContextSnapshot context) {
    switch (topic) {
      case PersonalTopic.streak:
      case PersonalTopic.money:
      case PersonalTopic.summary:
        return context.hasQuitDate ? topic.name : 'fresh';
      case PersonalTopic.cravings:
        return context.cravingsToday == 0 ? 'cravingsZero' : 'cravings';
      case PersonalTopic.plan:
        return context.goalsTotal == 0 ? 'planEmpty' : 'plan';
    }
  }

  List<String> _templatesFor(String key, String locale) {
    final bucket = _templates[key];
    if (bucket == null) return const [];
    final replies = bucket[locale] ?? bucket['en'];
    if (replies is! List) return const [];
    return replies.whereType<String>().toList();
  }

  /// Drops templates whose placeholders have no value (for example a trigger
  /// line before any craving has ever been logged).
  bool _isSatisfiable(String template, MitrContextSnapshot context) {
    if (template.contains('{trigger}') && context.topTrigger == null) {
      return false;
    }
    if (template.contains('{goal}') && context.nextGoalTitle == null) {
      return false;
    }
    if (template.contains('{days}') && !context.hasQuitDate) return false;
    return true;
  }

  String _render(String template, MitrContextSnapshot context) {
    return template
        .replaceAll('{days}', '${context.streakDays}')
        .replaceAll('{best}', '${context.bestStreakDays}')
        .replaceAll('{milestone}', '${context.nextMilestoneDays}')
        .replaceAll('{remaining}', '${context.daysRemaining}')
        .replaceAll('{money}', context.moneyLabel)
        .replaceAll('{hours}', context.hoursLabel)
        .replaceAll('{cravings}', '${context.cravingsToday}')
        .replaceAll('{trigger}', context.topTrigger ?? '')
        .replaceAll('{done}', '${context.goalsDone}')
        .replaceAll('{total}', '${context.goalsTotal}')
        .replaceAll('{goal}', context.nextGoalTitle ?? '');
  }
}
