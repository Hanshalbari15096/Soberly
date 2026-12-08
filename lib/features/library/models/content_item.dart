import 'package:flutter/material.dart';

enum ContentType {
  article,
  audio,
  video,
}

enum ContentLanguage {
  hindi,
  english,
}

extension ContentLanguageCode on ContentLanguage {
  /// The two-letter code used by the bundled JSON (`"lang": "hi" | "en"`).
  String get code => switch (this) {
        ContentLanguage.hindi => 'hi',
        ContentLanguage.english => 'en',
      };

  static ContentLanguage fromCode(String? code) => switch (code) {
        'hi' => ContentLanguage.hindi,
        'en' => ContentLanguage.english,
        _ => ContentLanguage.english,
      };
}

@immutable
class ContentItem {
  const ContentItem({
    required this.id,
    required this.slug,
    required this.titleHi,
    required this.titleEn,
    required this.type,
    required this.language,
    required this.sizeBytes,
    this.localPath,
    this.downloaded = false,
    this.descriptionHi,
    this.descriptionEn,
    this.durationSeconds,
    this.thumbnailAsset,
    this.tags = const [],
    this.externalUrl,
    this.sourceName,
  });

  final String id;
  final String slug;
  final String titleHi;
  final String titleEn;
  final ContentType type;
  final ContentLanguage language;
  final int sizeBytes;
  final String? localPath;
  final bool downloaded;
  final String? descriptionHi;
  final String? descriptionEn;
  final int? durationSeconds;
  final String? thumbnailAsset;
  final List<String> tags;
  final String? externalUrl;
  final String? sourceName;

  factory ContentItem.fromMap(Map<String, dynamic> map) => ContentItem(
    id: map['id'] as String,
    slug: map['slug'] as String,
    titleHi: map['title_hi'] as String,
    titleEn: map['title_en'] as String,
    type: ContentType.values.byName(map['type'] as String),
    language: ContentLanguageCode.fromCode(map['lang'] as String?),
    sizeBytes: map['size_bytes'] as int,
    localPath: map['local_path'] as String?,
    downloaded: (map['downloaded'] as int?) == 1,
    descriptionHi: map['description_hi'] as String?,
    descriptionEn: map['description_en'] as String?,
    durationSeconds: map['duration_seconds'] as int?,
    thumbnailAsset: map['thumbnail_asset'] as String?,
    tags: (map['tags'] as List?)?.cast<String>() ?? [],
    externalUrl: map['external_url'] as String?,
    sourceName: map['source_name'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'slug': slug,
    'title_hi': titleHi,
    'title_en': titleEn,
    'type': type.name,
    'lang': language.code,
    'size_bytes': sizeBytes,
    'local_path': localPath,
    'downloaded': downloaded ? 1 : 0,
    'description_hi': descriptionHi,
    'description_en': descriptionEn,
    'duration_seconds': durationSeconds,
    'thumbnail_asset': thumbnailAsset,
    'tags': tags,
    'external_url': externalUrl,
    'source_name': sourceName,
  };

  ContentItem copyWith({
    String? id,
    String? slug,
    String? titleHi,
    String? titleEn,
    ContentType? type,
    ContentLanguage? language,
    int? sizeBytes,
    String? localPath,
    bool? downloaded,
    String? descriptionHi,
    String? descriptionEn,
    int? durationSeconds,
    String? thumbnailAsset,
    List<String>? tags,
    String? externalUrl,
    String? sourceName,
  }) {
    return ContentItem(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      titleHi: titleHi ?? this.titleHi,
      titleEn: titleEn ?? this.titleEn,
      type: type ?? this.type,
      language: language ?? this.language,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      localPath: localPath ?? this.localPath,
      downloaded: downloaded ?? this.downloaded,
      descriptionHi: descriptionHi ?? this.descriptionHi,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      thumbnailAsset: thumbnailAsset ?? this.thumbnailAsset,
      tags: tags ?? this.tags,
      externalUrl: externalUrl ?? this.externalUrl,
      sourceName: sourceName ?? this.sourceName,
    );
  }

  String getTitle(String locale) => locale == 'hi' ? titleHi : titleEn;

  String getDescription(String locale) => locale == 'hi' ? (descriptionHi ?? '') : (descriptionEn ?? '');

  String getFormattedSize() {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String getFormattedDuration() {
    if (durationSeconds == null) return '';
    final minutes = durationSeconds! ~/ 60;
    final seconds = durationSeconds! % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  String get typeLabel {
    switch (type) {
      case ContentType.article:
        return 'Article';
      case ContentType.audio:
        return 'Audio';
      case ContentType.video:
        return 'Video';
    }
  }

  String get typeLabelHi {
    switch (type) {
      case ContentType.article:
        return 'लेख';
      case ContentType.audio:
        return 'ऑडियो';
      case ContentType.video:
        return 'वीडियो';
    }
  }

  String get languageLabel {
    return language == ContentLanguage.hindi ? 'हिन्दी' : 'English';
  }

  String get languageLabelHi {
    return language == ContentLanguage.hindi ? 'हिन्दी' : 'English';
  }

  String getTypeLabel(String locale) => locale == 'hi' ? typeLabelHi : typeLabel;

  String getLanguageLabel(String locale) => locale == 'hi' ? languageLabelHi : languageLabel;

  IconData get typeIcon {
    switch (type) {
      case ContentType.article:
        return Icons.article_rounded;
      case ContentType.audio:
        return Icons.audiotrack_rounded;
      case ContentType.video:
        return Icons.videocam_rounded;
    }
  }

  String getTypeIconAsset() {
    switch (type) {
      case ContentType.article:
        return 'assets/images/icon_article.svg';
      case ContentType.audio:
        return 'assets/images/icon_audio.svg';
      case ContentType.video:
        return 'assets/images/icon_video.svg';
    }
  }
}

@immutable
class ContentCategory {
  const ContentCategory({
    required this.id,
    required this.nameHi,
    required this.nameEn,
    this.iconAsset,
  });

  final String id;
  final String nameHi;
  final String nameEn;
  final String? iconAsset;

  String getName(String locale) => locale == 'hi' ? nameHi : nameEn;
}