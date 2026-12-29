import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Garde les clés API dans le stockage chiffré du système.
class ApiKeyStorage {
  static const _storage = FlutterSecureStorage(
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );

  static String _keyFor(String provider) => 'chat_api_key_$provider';

  /// Renvoie une chaîne vide si la clé est absente ou illisible.
  Future<String> read(String provider) async {
    try {
      return await _storage.read(key: _keyFor(provider)) ?? '';
    } catch (_) {
      return '';
    }
  }

  /// Renvoie false si le stockage sécurisé n'est pas disponible.
  Future<bool> write(String provider, String apiKey) async {
    try {
      if (apiKey.isEmpty) {
        await _storage.delete(key: _keyFor(provider));
      } else {
        await _storage.write(key: _keyFor(provider), value: apiKey);
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}
