import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/crisis.dart';
import '../../../core/data/data_loader.dart';

class CrisisDetectorImpl implements CrisisDetector {
  CrisisDetectorImpl._();

  static final CrisisDetectorImpl _instance = CrisisDetectorImpl._();
  static CrisisDetectorImpl get instance => _instance;

  Map<String, dynamic> _crisisData = {};
  bool _initialized = false;

  /// Seeds the phrase pack directly instead of reading the asset bundle.
  /// Lets tests exercise the real `crisis_phrases.json` without a binding.
  @visibleForTesting
  void loadDataForTest(Map<String, dynamic> data) {
    _crisisData = data;
    _initialized = true;
  }

  Future<void> initialize() async {
    if (_initialized) return;

    final loader = DataLoader();

    final data = await loader.loadObject(
      'assets/data/crisis_phrases.json',
      fallback: {'categories': {}},
    );
    _crisisData = data;

    _initialized = true;
  }

  // Keep letters and combining marks from any script (Devanagari matras are
  // marks, not letters), plus digits, whitespace and apostrophes. `\w` is
  // ASCII-only here and silently erased Devanagari input before matching.
  static final RegExp _nonWord = RegExp(r"[^\p{L}\p{M}\p{N}\s']", unicode: true);
  static final RegExp _whitespace = RegExp(r'\s+');

  // Normalize text for matching
  String _normalize(String text) {
    return text
        .toLowerCase()
        .replaceAll(_nonWord, ' ')
        .replaceAll(_whitespace, ' ')
        .trim();
  }

  @override
  Future<CrisisEvent?> detect(String text, String locale) async {
    if (!_initialized) await initialize();

    final normalized = _normalize(text);
    final words = normalized.split(' ');

    // 1. Check self_harm category (highest priority)
    final selfHarmEvent = _checkCategory(
      normalized,
      words,
      'self_harm',
      CrisisSeverity.imminent,
      locale,
    );
    if (selfHarmEvent != null) return selfHarmEvent;

    // 2. Check hopelessness category
    final hopelessnessEvent = _checkCategory(
      normalized,
      words,
      'hopelessness',
      CrisisSeverity.high,
      locale,
    );
    if (hopelessnessEvent != null) return hopelessnessEvent;

    // 3. Check acute_withdrawal category
    final withdrawalEvent = _checkCategory(
      normalized,
      words,
      'acute_withdrawal',
      CrisisSeverity.high,
      locale,
    );
    if (withdrawalEvent != null) return withdrawalEvent;

    // 4. Check high-risk patterns (prefixes) combined with self-harm words
    final highRiskEvent = _checkHighRiskPatterns(normalized, words, locale);
    if (highRiskEvent != null) return highRiskEvent;

    // 5. Check Hinglish patterns
    final hinglishEvent = _checkHinglishPatterns(normalized, words, locale);
    if (hinglishEvent != null) return hinglishEvent;

    return null;
  }

  CrisisEvent? _checkCategory(
    String normalized,
    List<String> words,
    String category,
    CrisisSeverity severity,
    String locale,
  ) {
    final categoryData = _crisisData['categories']?[category];
    if (categoryData == null) return null;

    // Check phrases across all supported languages regardless of UI locale
    // so Hindi/Hinglish crisis input is caught in English mode and vice versa.
    final phraseSet = <String>{};
    if (categoryData is Map) {
      for (final value in categoryData.values) {
        if (value is List) {
          for (final item in value) {
            phraseSet.add(item.toString());
          }
        }
      }
    }
    final phrases = phraseSet.toList();

    final matchedPhrases = <String>[];

    for (final phrase in phrases) {
      final phraseLower = phrase.toLowerCase();

      // Exact phrase match
      if (normalized.contains(phraseLower)) {
        matchedPhrases.add(phrase);
        continue;
      }

      // Word-by-word check for multi-word phrases
      final phraseWords = phraseLower.split(' ');
      if (phraseWords.length > 1) {
        // Check if all words appear in order (sliding window)
        for (int i = 0; i <= words.length - phraseWords.length; i++) {
          bool match = true;
          for (int j = 0; j < phraseWords.length; j++) {
            if (words[i + j] != phraseWords[j]) {
              match = false;
              break;
            }
          }
          if (match) {
            matchedPhrases.add(phrase);
            break;
          }
        }
      }
      // Single word match
      else if (words.contains(phraseLower)) {
        matchedPhrases.add(phrase);
      }
    }

    if (matchedPhrases.isNotEmpty) {
      return CrisisEvent(
        severity: severity,
        matchedPhrases: matchedPhrases,
        detectedAt: DateTime.now(),
        userMessage: '', // Will be set by caller
        category: category,
      );
    }

    return null;
  }

  CrisisEvent? _checkHighRiskPatterns(
    String normalized,
    List<String> words,
    String locale,
  ) {
    final patterns = (_crisisData['high_risk_patterns'] as List?) ?? [];
    final selfHarmMap = _crisisData['categories']?['self_harm'];
    final selfHarmPhrases = <String>[
      if (selfHarmMap is Map)
        for (final value in selfHarmMap.values)
          if (value is List)
            for (final item in value) item.toString(),
    ];

    for (final pattern in patterns) {
      final patternText = pattern.toString();
      if (normalized.contains(patternText.toLowerCase())) {
        // Check if any self-harm word follows the pattern
        final patternIndex = normalized.indexOf(patternText.toLowerCase());
        final afterPattern = normalized.substring(patternIndex + patternText.length);

        for (final selfHarmPhrase in selfHarmPhrases) {
          if (afterPattern.contains(selfHarmPhrase.toLowerCase())) {
            return CrisisEvent(
              severity: CrisisSeverity.imminent,
              matchedPhrases: [pattern, selfHarmPhrase],
              detectedAt: DateTime.now(),
              userMessage: '',
              category: 'self_harm',
            );
          }
        }
      }
    }
    return null;
  }

  CrisisEvent? _checkHinglishPatterns(
    String normalized,
    List<String> words,
    String locale,
  ) {
    final patterns = (_crisisData['hinglish_patterns'] as List?) ?? [];

    for (final pattern in patterns) {
      if (normalized.contains(pattern.toLowerCase())) {
        return CrisisEvent(
          severity: CrisisSeverity.imminent,
          matchedPhrases: [pattern],
          detectedAt: DateTime.now(),
          userMessage: '',
          category: 'self_harm',
        );
      }
    }
    return null;
  }
}