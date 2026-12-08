import 'package:drift/drift.dart';
import '../models/content_item.dart';
import '../../../core/data/data_loader.dart';
import '../../../core/db/database.dart' as db;

class LibraryRepository {
  LibraryRepository(this._db);

  final db.AppDatabase _db;

  // Load content items from bundled JSON (with local DB fallback for download status)
  Future<List<ContentItem>> getContentItems({
    String locale = 'en',
    ContentType? type,
    ContentLanguage? language,
    String? category,
    String? tag,
    int limit = 50,
  }) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/content_items.json',
      fallback: {'items': [], 'categories': []},
    );

    final items = (data['items'] as List?) ?? [];
    var filtered = items
        .where((item) {
          final itemLocale = item['lang'] as String? ?? 'en';
          if (itemLocale != locale) return false;
          if (type != null && item['type'] != type.name) return false;
          if (language != null && item['lang'] != language.code) return false;
          if (tag != null && !(item['tags'] as List? ?? []).contains(tag)) return false;
          return true;
        })
        .take(limit)
        .map((item) => ContentItem.fromMap(Map<String, dynamic>.from(item)))
        .toList();

    // Enhance with local download status from DB
    if (filtered.isNotEmpty) {
      final ids = filtered.map((e) => e.id).toList();
      final localItems = await (_db.select(_db.contentItems)
            ..where((t) => t.id.isIn(ids)))
          .get();
      final localMap = {for (var l in localItems) l.id: l};

      filtered = filtered.map((item) {
        final local = localMap[item.id];
        // Only items the user actually saved report as downloaded — the
        // bundled JSON ships with `downloaded: 0`.
        final saved = local?.downloaded ?? false;
        return item.copyWith(
          downloaded: saved,
          localPath: saved ? (local?.localPath ?? 'assets/data/${item.id}') : item.localPath,
        );
      }).toList();
    }

    return filtered;
  }

  Future<List<ContentCategory>> getCategories({String locale = 'en'}) async {
    final loader = DataLoader();
    final data = await loader.loadObject(
      'assets/data/content_items.json',
      fallback: {'categories': []},
    );

    final categories = (data['categories'] as List?) ?? [];
    return categories
        .map((c) => ContentCategory(
              id: c['id'] as String,
              nameHi: c['name_hi'] as String,
              nameEn: c['name_en'] as String,
              iconAsset: c['icon_asset'] as String?,
            ))
        .toList();
  }

  Future<ContentItem?> getItemById(String id, String locale) async {
    final items = await getContentItems(locale: locale, limit: 1000);
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> markDownloaded({
    required String itemId,
    required String localPath,
    ContentItem? item,
  }) async {
    final existing = await (_db.select(_db.contentItems)
          ..where((t) => t.id.equals(itemId)))
        .getSingleOrNull();
    if (existing != null) {
      await (_db.update(_db.contentItems)..where((t) => t.id.equals(itemId)))
          .write(
        db.ContentItemsCompanion(
          downloaded: const Value(true),
          localPath: Value(localPath),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      await _db.into(_db.contentItems).insert(
        db.ContentItemsCompanion.insert(
          id: itemId,
          slug: item?.slug ?? itemId,
          titleHi: item?.titleHi ?? itemId,
          titleEn: item?.titleEn ?? itemId,
          type: item?.type.name ?? 'article',
          lang: item?.language.code ?? 'en',
          sizeBytes: item?.sizeBytes ?? 0,
          localPath: Value(localPath),
          downloaded: const Value(true),
        ),
      );
    }
  }

  Future<bool> isDownloaded(String itemId) async {
    final result = await _db.customSelect(
      'SELECT downloaded FROM content_items WHERE id = ?',
      variables: <Variable>[Variable<String>(itemId)],
    ).getSingleOrNull();
    return (result?.data['downloaded'] as int?) == 1;
  }

  /// Saves a bundled item to the local library.
  ///
  /// The content ships inside the APK, so "downloading" is a local commit:
  /// the row is written to Drift and the UI can show the saved state. Nothing
  /// leaves the device and no network call is made.
  Future<void> saveOffline(ContentItem item) => markDownloaded(
        itemId: item.id,
        localPath: 'assets/data/${item.id}',
        item: item,
      );
}