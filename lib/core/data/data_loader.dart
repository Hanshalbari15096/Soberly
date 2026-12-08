import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:flutter/services.dart' show rootBundle;

/// Fail-soft JSON loader for bundled assets (AGENTS: "validate JSON shape at
/// load, fail soft to bundled defaults").
///
/// Results are memoised per asset path in process-wide caches, so repeated
/// screen builds and multiple repositories reading the same file decode it
/// once. Call [clearCache] in tests.
class DataLoader {
  /// Shared across every `DataLoader()` instance on purpose: call sites create
  /// the loader ad hoc, and a per-instance cache would never hit.
  static final Map<String, Future<Map<String, dynamic>>> _objectCache = {};
  static final Map<String, Future<List<dynamic>>> _listCache = {};

  /// Drops all memoised assets. Intended for tests.
  static void clearCache() {
    _objectCache.clear();
    _listCache.clear();
  }

  /// Load a bundled JSON object asset. Returns [fallback] on any error so the
  /// app never hard-crashes on a missing/malformed data file.
  Future<Map<String, dynamic>> loadObject(
    String path, {
    required Map<String, dynamic> fallback,
  }) {
    return _objectCache.putIfAbsent(path, () => _readObject(path, fallback));
  }

  /// Load a bundled JSON array asset. Returns [fallback] on any error.
  Future<List<dynamic>> loadList(
    String path, {
    required List<dynamic> fallback,
  }) {
    return _listCache.putIfAbsent(path, () => _readList(path, fallback));
  }

  Future<Map<String, dynamic>> _readObject(
    String path,
    Map<String, dynamic> fallback,
  ) async {
    try {
      final raw = await rootBundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      _warn('data: $path is not a JSON object, using fallback');
    } catch (e) {
      _warn('data: failed to load $path: $e, using fallback');
    }
    return fallback;
  }

  Future<List<dynamic>> _readList(
    String path,
    List<dynamic> fallback,
  ) async {
    try {
      final raw = await rootBundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is List) return decoded;
      _warn('data: $path is not a JSON array, using fallback');
    } catch (e) {
      _warn('data: failed to load $path: $e, using fallback');
    }
    return fallback;
  }

  /// Asset-load diagnostics only exist in debug builds: release stays silent
  /// and no data is ever written to a log. Messages carry the asset path and
  /// the decoder error only — never user content.
  static void _warn(String message) {
    if (kDebugMode) debugPrint(message);
  }
}
