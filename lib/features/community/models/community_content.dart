import 'package:flutter/foundation.dart';

enum ContentType {
  story,
  wisdom,
  pledge,
}

enum StoryCategory {
  earlyRecovery,
  longTerm,
  familySupport,
  professionalHelp,
  spiritual,
  other,
}

@immutable
class RecoveryStory {
  const RecoveryStory({
    required this.id,
    required this.title,
    required this.content,
    required this.authorAlias,
    required this.cleanDays,
    required this.category,
    required this.locale,
    this.imageAsset,
    this.createdAt,
  });

  final String id;
  final String title;
  final String content;
  final String authorAlias;
  final int cleanDays;
  final StoryCategory category;
  final String locale;
  final String? imageAsset;
  final DateTime? createdAt;

  factory RecoveryStory.fromMap(Map<String, dynamic> map) => RecoveryStory(
    id: map['id'] as String,
    title: map['title'] as String,
    content: map['content'] as String,
    authorAlias: map['author_alias'] as String,
    cleanDays: map['clean_days'] as int,
    category: StoryCategory.values.byName(map['category'] as String),
    locale: map['locale'] as String,
    imageAsset: map['image_asset'] as String?,
    createdAt: map['created_at'] != null
        ? DateTime.parse(map['created_at'] as String)
        : null,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'content': content,
    'author_alias': authorAlias,
    'clean_days': cleanDays,
    'category': category.name,
    'locale': locale,
    'image_asset': imageAsset,
    'created_at': createdAt?.toIso8601String(),
  };

  String get categoryLabel {
    switch (category) {
      case StoryCategory.earlyRecovery:
        return 'Early Recovery';
      case StoryCategory.longTerm:
        return 'Long-term Recovery';
      case StoryCategory.familySupport:
        return 'Family Support';
      case StoryCategory.professionalHelp:
        return 'Professional Help';
      case StoryCategory.spiritual:
        return 'Spiritual Path';
      case StoryCategory.other:
        return 'Other';
    }
  }

  String get categoryLabelHi {
    switch (category) {
      case StoryCategory.earlyRecovery:
        return 'शुरुआती रिकवरी';
      case StoryCategory.longTerm:
        return 'दीर्घकालिक रिकवरी';
      case StoryCategory.familySupport:
        return 'पारिवारिक सहारा';
      case StoryCategory.professionalHelp:
        return 'पेशेवर मदद';
      case StoryCategory.spiritual:
        return 'आध्यात्मिक मार्ग';
      case StoryCategory.other:
        return 'अन्य';
    }
  }

  String get categoryLabelGu {
    switch (category) {
      case StoryCategory.earlyRecovery:
        return 'પ્રારંભિક સ્વસ્થતા';
      case StoryCategory.longTerm:
        return 'લાંબા ગાળાની સ્વસ્થતા';
      case StoryCategory.familySupport:
        return 'પરિવાર સહાય';
      case StoryCategory.professionalHelp:
        return 'વ્યાવસાયિક મદદ';
      case StoryCategory.spiritual:
        return 'આધ્યાત્મિક માર્ગ';
      case StoryCategory.other:
        return 'અન્ય';
    }
  }

  String getCategoryLabel(String locale) => switch (locale) {
        'hi' => categoryLabelHi,
        'gu' => categoryLabelGu,
        _ => categoryLabel,
      };

  String get formattedCleanTime {
    if (cleanDays < 30) {
      return '$cleanDays days';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'month' : 'months'}';
    } else {
      final years = cleanDays ~/ 365;
      return '$years ${years == 1 ? 'year' : 'years'}';
    }
  }

  String get formattedCleanTimeHi {
    if (cleanDays < 30) {
      return '$cleanDays दिन';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'महीना' : 'महीने'}';
    } else {
      final years = cleanDays ~/ 365;
      return '$years ${years == 1 ? 'साल' : 'साल'}';
    }
  }

  String get formattedCleanTimeGu {
    if (cleanDays < 30) {
      return '$cleanDays દિવસ';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'મહિનો' : 'મહિના'}';
    } else {
      final years = cleanDays ~/ 365;
      return '$years વર્ષ';
    }
  }

  String getFormattedCleanTime(String locale) => switch (locale) {
        'hi' => formattedCleanTimeHi,
        'gu' => formattedCleanTimeGu,
        _ => formattedCleanTime,
      };
}

@immutable
class PeerWisdom {
  const PeerWisdom({
    required this.id,
    required this.text,
    required this.authorAlias,
    required this.cleanDays,
    required this.locale,
    this.tags = const [],
    this.upvotes = 0,
  });

  final String id;
  final String text;
  final String authorAlias;
  final int cleanDays;
  final String locale;
  final List<String> tags;
  final int upvotes;

  factory PeerWisdom.fromMap(Map<String, dynamic> map) => PeerWisdom(
    id: map['id'] as String,
    text: map['text'] as String,
    authorAlias: map['author_alias'] as String,
    cleanDays: map['clean_days'] as int,
    locale: map['locale'] as String,
    tags: (map['tags'] as List?)?.cast<String>() ?? [],
    upvotes: map['upvotes'] as int? ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'text': text,
    'author_alias': authorAlias,
    'clean_days': cleanDays,
    'locale': locale,
    'tags': tags,
    'upvotes': upvotes,
  };

  String get formattedCleanTime {
    if (cleanDays < 30) {
      return '$cleanDays days clean';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'month' : 'months'} clean';
    } else {
      final years = cleanDays ~/ 365;
      return '$years ${years == 1 ? 'year' : 'years'} clean';
    }
  }

  String get formattedCleanTimeHi {
    if (cleanDays < 30) {
      return '$cleanDays दिन नशामुक्त';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'महीना' : 'महीने'} नशामुक्त';
    } else {
      final years = cleanDays ~/ 365;
      return '$years ${years == 1 ? 'साल' : 'साल'} नशामुक्त';
    }
  }

  String get formattedCleanTimeGu {
    if (cleanDays < 30) {
      return '$cleanDays દિવસ સ્વચ્છ';
    } else if (cleanDays < 365) {
      final months = cleanDays ~/ 30;
      return '$months ${months == 1 ? 'મહિનો' : 'મહિના'} સ્વચ્છ';
    } else {
      final years = cleanDays ~/ 365;
      return '$years વર્ષ સ્વચ્છ';
    }
  }

  String getFormattedCleanTime(String locale) => switch (locale) {
        'hi' => formattedCleanTimeHi,
        'gu' => formattedCleanTimeGu,
        _ => formattedCleanTime,
      };
}

@immutable
class AnonymousPledge {
  const AnonymousPledge({
    required this.id,
    required this.text,
    required this.locale,
    this.createdAt,
    this.reactions = const [],
  });

  final String id;
  final String text;
  final String locale;
  final DateTime? createdAt;
  final List<String> reactions; // emoji codes like '💪', '🙏', '❤️'

  factory AnonymousPledge.fromMap(Map<String, dynamic> map) => AnonymousPledge(
    id: map['id'] as String,
    text: map['text'] as String,
    locale: map['locale'] as String,
    createdAt: map['created_at'] != null
        ? DateTime.parse(map['created_at'] as String)
        : null,
    reactions: (map['reactions'] as List?)?.cast<String>() ?? [],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'text': text,
    'locale': locale,
    'created_at': createdAt?.toIso8601String(),
    'reactions': reactions,
  };

  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(createdAt ?? now);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  String get timeAgoHi {
    final now = DateTime.now();
    final diff = now.difference(createdAt ?? now);
    if (diff.inMinutes < 60) return '${diff.inMinutes} मिनट पहले';
    if (diff.inHours < 24) return '${diff.inHours} घंटे पहले';
    return '${diff.inDays} दिन पहले';
  }

  String get timeAgoGu {
    final now = DateTime.now();
    final diff = now.difference(createdAt ?? now);
    if (diff.inMinutes < 60) return '${diff.inMinutes} મિનિટ પહેલાં';
    if (diff.inHours < 24) return '${diff.inHours} કલાક પહેલાં';
    return '${diff.inDays} દિવસ પહેલાં';
  }

  String getTimeAgo(String locale) => switch (locale) {
        'hi' => timeAgoHi,
        'gu' => timeAgoGu,
        _ => timeAgo,
      };
}