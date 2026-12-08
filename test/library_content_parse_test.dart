import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:muktipath/features/library/models/content_item.dart';

Map<String, dynamic> _bundledContent() {
  final raw = File('assets/data/content_items.json').readAsStringSync();
  return jsonDecode(raw) as Map<String, dynamic>;
}

void main() {
  group('ContentItem.fromMap', () {
    test('parses every bundled item', () {
      final items = _bundledContent()['items'] as List<dynamic>;
      expect(items, isNotEmpty);

      for (final raw in items) {
        final item = ContentItem.fromMap(Map<String, dynamic>.from(raw as Map));
        expect(item.id, isNotEmpty);
        expect(item.titleEn, isNotEmpty);
      }
    });

    test('maps the two-letter JSON language codes to enum values', () {
      // Regression: the enum values are `hindi`/`english`, while the bundled
      // JSON uses `"hi"`/`"en"`. `values.byName` threw and the whole Library
      // tab rendered "Error loading content".
      final items = _bundledContent()['items'] as List<dynamic>;
      final languages = items
          .map((raw) => ContentItem.fromMap(Map<String, dynamic>.from(raw as Map)).language)
          .toSet();

      expect(languages, contains(ContentLanguage.hindi));
      expect(languages, contains(ContentLanguage.english));
    });

    test('round-trips through toMap', () {
      final raw = (_bundledContent()['items'] as List<dynamic>).first;
      final item = ContentItem.fromMap(Map<String, dynamic>.from(raw as Map));
      final roundTripped = ContentItem.fromMap(item.toMap());

      expect(roundTripped.id, item.id);
      expect(roundTripped.language, item.language);
      expect(roundTripped.type, item.type);
      expect(roundTripped.tags, item.tags);
    });

    test('falls back to English for an unknown language code', () {
      final raw = (_bundledContent()['items'] as List<dynamic>).first;
      final map = Map<String, dynamic>.from(raw as Map)..['lang'] = 'xx';
      expect(ContentItem.fromMap(map).language, ContentLanguage.english);
    });
  });
}
