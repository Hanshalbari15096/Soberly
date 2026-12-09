import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Online Mitr settings, stored on the device only.
///
/// The API key lives in the platform keystore (EncryptedSharedPreferences on
/// Android), never in SharedPreferences, never in source, never in a log. The
/// feature is off by default: without an explicit enable there is no outbound
/// call at all.
class MitrSettings {
  const MitrSettings({this.apiKey = '', this.onlineEnabled = false});

  final String apiKey;
  final bool onlineEnabled;

  /// True only when the user turned it on *and* a key is present.
  bool get isUsable => onlineEnabled && apiKey.trim().isNotEmpty;

  bool get hasKey => apiKey.trim().isNotEmpty;

  MitrSettings copyWith({String? apiKey, bool? onlineEnabled}) {
    return MitrSettings(
      apiKey: apiKey ?? this.apiKey,
      onlineEnabled: onlineEnabled ?? this.onlineEnabled,
    );
  }
}

class MitrSettingsNotifier extends StateNotifier<MitrSettings> {
  MitrSettingsNotifier(this._storage) : super(const MitrSettings()) {
    _load();
  }

  final FlutterSecureStorage _storage;

  static const _kApiKey = 'mitr.api_key';
  static const _kEnabled = 'mitr.online_enabled';

  Future<void> _load() async {
    try {
      final key = await _storage.read(key: _kApiKey);
      final enabled = await _storage.read(key: _kEnabled);
      if (!mounted) return;
      state = MitrSettings(
        apiKey: key ?? '',
        onlineEnabled: enabled == 'true',
      );
    } catch (_) {
      // No keystore (tests, unsupported desktop): stay offline-only.
    }
  }

  /// Saves the key. An empty key also switches online mode off, so there is no
  /// state where "enabled" means "will attempt a call with no credential".
  Future<void> saveKey(String value) async {
    final trimmed = value.trim();
    final enabled = trimmed.isNotEmpty && state.onlineEnabled;
    try {
      if (trimmed.isEmpty) {
        await _storage.delete(key: _kApiKey);
      } else {
        await _storage.write(key: _kApiKey, value: trimmed);
      }
      await _storage.write(key: _kEnabled, value: enabled ? 'true' : 'false');
    } catch (_) {
      // Keep the in-memory value so the UI still reflects the intent.
    }
    state = MitrSettings(apiKey: trimmed, onlineEnabled: enabled);
  }

  Future<void> setEnabled(bool enabled) async {
    if (enabled && !state.hasKey) return;
    try {
      await _storage.write(key: _kEnabled, value: enabled ? 'true' : 'false');
    } catch (_) {
      // In-memory only, same as above.
    }
    state = state.copyWith(onlineEnabled: enabled);
  }

  /// Used by "delete all data" so a wiped app leaves no credential behind.
  Future<void> clear() async {
    try {
      await _storage.delete(key: _kApiKey);
      await _storage.delete(key: _kEnabled);
    } catch (_) {
      // Nothing stored to begin with.
    }
    state = const MitrSettings();
  }
}

final mitrSettingsProvider =
    StateNotifierProvider<MitrSettingsNotifier, MitrSettings>((ref) {
  return MitrSettingsNotifier(
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );
});

/// Whether online Mitr is currently usable. Drives both the Settings switch
/// state and the "Online" badge in the chat header.
final mitrOnlineEnabledProvider = Provider<bool>((ref) {
  return ref.watch(mitrSettingsProvider).isUsable;
});
