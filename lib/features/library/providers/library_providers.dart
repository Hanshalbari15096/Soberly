import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/content_item.dart' as lib_model;
import '../services/library_repository.dart';
import '../../../core/providers.dart';

// Repository provider
final libraryRepositoryProvider = Provider<LibraryRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return LibraryRepository(database);
});

// Content items provider with filtering
final contentItemsProvider = FutureProvider.family<List<lib_model.ContentItem>, ({String locale, lib_model.ContentType? type})>((ref, params) async {
  final repo = ref.read(libraryRepositoryProvider);
  return repo.getContentItems(
    locale: params.locale,
    type: params.type,
    limit: 100,
  );
});

// Categories provider
final contentCategoriesProvider = FutureProvider.family<List<lib_model.ContentCategory>, String>((ref, locale) async {
  final repo = ref.read(libraryRepositoryProvider);
  return repo.getCategories(locale: locale);
});

// Single item provider
final contentItemProvider = FutureProvider.family<lib_model.ContentItem?, ({String id, String locale})>((ref, params) async {
  final repo = ref.read(libraryRepositoryProvider);
  return repo.getItemById(params.id, params.locale);
});

// Download status provider
final downloadStatusProvider = FutureProvider.family<bool, String>((ref, itemId) async {
  final repo = ref.read(libraryRepositoryProvider);
  return repo.isDownloaded(itemId);
});