import '../../../core/app_config.dart';

/// Configuration for optional online Mitr AI.
///
/// Mitr works fully offline by default (intent engine + bundled replies).
/// When an online key is available (via `--dart-define` or the temporary
/// testing key in [AppConfig]), Mitr enhances replies online and falls back
/// seamlessly to offline mode whenever unavailable.
class MitrConfig {
  const MitrConfig._();

  static const String _envBaseUrl = String.fromEnvironment('GROQ_BASE_URL');
  static const String _envModel = String.fromEnvironment('GROQ_MODEL');

  /// Active API key (Groq `gsk_...` or xAI Grok `xai-...`).
  static String get groqApiKey => AppConfig.grokApiKey;

  /// Resolves base URL automatically from key prefix unless overridden.
  static String resolveBaseUrl([String? apiKey]) {
    if (_envBaseUrl.trim().isNotEmpty) return _envBaseUrl.trim();
    final key = (apiKey ?? groqApiKey).trim();
    if (key.startsWith('xai-')) {
      return 'https://api.x.ai/v1';
    }
    return 'https://api.groq.com/openai/v1';
  }

  /// Ordered model chain for [apiKey], unless overridden via
  /// `--dart-define=GROQ_MODEL=...`.
  ///
  /// Providers retire model ids over time (Groq removed
  /// `llama-3.3-70b-versatile` — every call then 404s with
  /// `model_not_found`). Trying the next model in the chain keeps Mitr
  /// online instead of silently degrading to canned offline replies.
  static List<String> resolveModels([String? apiKey]) {
    if (_envModel.trim().isNotEmpty) return [_envModel.trim()];
    final key = (apiKey ?? groqApiKey).trim();
    if (key.startsWith('xai-')) {
      return const ['grok-3-mini'];
    }
    return const [
      'openai/gpt-oss-20b',
      'openai/gpt-oss-120b',
      'qwen/qwen3.8-27b',
    ];
  }

  /// Primary model for [apiKey] (first of [resolveModels]).
  static String resolveModel([String? apiKey]) => resolveModels(apiKey).first;

  static String get groqBaseUrl => resolveBaseUrl();
  static String get groqModel => resolveModel();

  static bool get hasOnlineKey => groqApiKey.trim().isNotEmpty;
}
