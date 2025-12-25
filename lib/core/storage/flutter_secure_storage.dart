import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final FlutterSecureStorage _secureStorage;
  final String _sessionIdKey;

  SecureStorage(this._secureStorage, this._sessionIdKey);
  // ============================================================================
  // SECURE SESSION STORAGE
  // ============================================================================
  Future<void> saveSessionId(String sessionId) async {
    try {
      await _secureStorage.write(key: _sessionIdKey, value: sessionId);
    } catch (e) {
      throw Exception('Failed to save session: $e');
    }
  }

  Future<String?> getSessionId() async {
    try {
      return await _secureStorage.read(key: _sessionIdKey);
    } catch (e) {
      return null;
    }
  }

  Future<void> deleteSessionId() async {
    try {
      await _secureStorage.delete(key: _sessionIdKey);
    } catch (e) {
      throw Exception('Failed to delete session: $e');
    }
  }

  Future<bool> hasValidSession() async {
    final sessionId = await getSessionId();
    return sessionId != null && sessionId.isNotEmpty;
  }
}
