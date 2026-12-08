import 'package:flutter/foundation.dart';

enum CrisisSeverity {
  none,
  elevated,
  high,
  imminent,
}

@immutable
class CrisisEvent {
  const CrisisEvent({
    required this.severity,
    required this.matchedPhrases,
    required this.detectedAt,
    required this.userMessage,
    this.category,
  });

  final CrisisSeverity severity;
  final List<String> matchedPhrases;
  final DateTime detectedAt;
  final String userMessage;
  final String? category; // 'self_harm', 'hopelessness', 'acute_withdrawal'

  bool get isCrisis => severity != CrisisSeverity.none;

  bool get shouldBlockIntentEngine => severity.index >= CrisisSeverity.high.index;

  Map<String, dynamic> toLogMap() => {
    'severity': severity.name,
    'matched_phrases': matchedPhrases,
    'detected_at': detectedAt.toIso8601String(),
    'user_message': userMessage,
    'category': category,
  };
}

abstract class CrisisDetector {
  Future<CrisisEvent?> detect(String text, String locale);
}