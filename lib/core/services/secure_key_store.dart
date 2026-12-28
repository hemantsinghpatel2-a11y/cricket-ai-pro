import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Encrypted local storage for user-supplied Gemini API key.
/// Device-saved key overrides `--dart-define=GEMINI_API_KEY` at runtime.
class SecureKeyStore {
  SecureKeyStore({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  static const String _geminiKeyField = 'cricketai_gemini_api_key';
  final FlutterSecureStorage _storage;

  Future<String?> readGeminiApiKey() async {
    try {
      final val = await _storage.read(key: _geminiKeyField);
      if (val == null || val.trim().isEmpty) return null;
      return val.trim();
    } catch (_) {
      return null;
    }
  }

  Future<void> saveGeminiApiKey(String key) async {
    final trimmed = key.trim();
    if (trimmed.isEmpty) {
      await clearGeminiApiKey();
      return;
    }
    await _storage.write(key: _geminiKeyField, value: trimmed);
  }

  Future<void> clearGeminiApiKey() async {
    await _storage.delete(key: _geminiKeyField);
  }
}
