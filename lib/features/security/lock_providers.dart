import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/prefs.dart';

/// Whether the optional app lock is configured and switched on.
final lockEnabledProvider = StateProvider<bool>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return prefs.getBool(PrefKeys.lockEnabled) ?? false;
});

/// Cleared whenever the app goes to the background; the gate shows the PIN
/// screen until it is set again.
final unlockedProvider = StateProvider<bool>((ref) => false);

/// Salted SHA-256 PIN check.
///
/// The PIN itself is never stored. Hashing does not make a four-digit code
/// strong — it only means a stolen preferences file does not hand over the PIN
/// the user may also use elsewhere.
class LockController {
  LockController(this._ref);

  final Ref _ref;

  SharedPreferences get _prefs => _ref.read(sharedPreferencesProvider);

  String? get _salt => _prefs.getString(PrefKeys.lockPinSalt);
  String? get _hash => _prefs.getString(PrefKeys.lockPinHash);

  bool get hasPin => (_salt ?? '').isNotEmpty && (_hash ?? '').isNotEmpty;

  String _digest(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();

  bool verify(String pin) {
    final salt = _salt;
    final hash = _hash;
    if (salt == null || hash == null) return false;
    return _digest(pin, salt) == hash;
  }

  /// Saves a new PIN and unlocks the current session: the user just proved
  /// they know it, so asking again immediately would be noise.
  Future<void> setPin(String pin) async {
    final salt = _newSalt();
    await _prefs.setString(PrefKeys.lockPinSalt, salt);
    await _prefs.setString(PrefKeys.lockPinHash, _digest(pin, salt));
    await _prefs.setBool(PrefKeys.lockEnabled, true);
    _ref.read(lockEnabledProvider.notifier).state = true;
    _ref.read(unlockedProvider.notifier).state = true;
  }

  Future<void> disable() async {
    await _prefs.remove(PrefKeys.lockPinSalt);
    await _prefs.remove(PrefKeys.lockPinHash);
    await _prefs.remove(PrefKeys.lockEnabled);
    _ref.read(lockEnabledProvider.notifier).state = false;
    _ref.read(unlockedProvider.notifier).state = true;
  }

  String _newSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }
}

final lockControllerProvider =
    Provider<LockController>((ref) => LockController(ref));
