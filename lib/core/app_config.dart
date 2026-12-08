/// Build-time and testing app configuration.
///
/// Production secrets are injected with `--dart-define` and never logged or
/// committed. There is deliberately no hardcoded fallback: without a define,
/// [grokApiKey] is empty, [MitrConfig.hasOnlineKey] is false, and Mitr runs
/// fully offline.
class AppConfig {
  const AppConfig._();

  static const String _envGroqKey = String.fromEnvironment('GROQ_API_KEY');
  static const String _envGrokKey = String.fromEnvironment('GROK_API');

  /// Active API key: `--dart-define=GROQ_API_KEY` -> `--dart-define=GROK_API`.
  /// Empty when neither is supplied, which keeps the app offline-only.
  static String get grokApiKey {
    if (_envGroqKey.trim().isNotEmpty) return _envGroqKey.trim();
    if (_envGrokKey.trim().isNotEmpty) return _envGrokKey.trim();
    return '';
  }

  static bool get hasGrokApiKey => grokApiKey.isNotEmpty;
}
