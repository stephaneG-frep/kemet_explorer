import 'api_key_storage.dart';
import 'chatbot_service.dart';
import 'local_storage_service.dart';

/// Réglages du chatbot: les clés vont dans le stockage sécurisé, le reste
/// (fournisseur, modèle, adresse) dans les préférences.
class ChatConfigRepository {
  final _prefs = LocalStorageService();
  final _keys = ApiKeyStorage();
  final _service = ChatbotService();

  /// Anciens modèles par défaut, enregistrés par les versions précédentes.
  static const _outdatedDefaults = {
    'gpt-4.1-mini',
    'claude-3-5-sonnet-latest',
    'gemini-1.5-pro',
  };

  Future<(ChatProvider, Map<ChatProvider, ChatProviderConfig>)> load() async {
    final savedProvider = await _prefs.loadChatProvider();
    final saved = await _prefs.loadChatProviderConfigs();
    final configs = <ChatProvider, ChatProviderConfig>{};
    var migrated = false;

    for (final p in ChatProvider.values) {
      final map = saved[p.name];
      var model = map?['model'] ?? '';
      if (model.isEmpty || _outdatedDefaults.contains(model)) {
        model = _service.defaultModel(p);
      }
      final endpoint = map?['endpoint'] ?? '';

      // Les versions précédentes enregistraient la clé en clair.
      final plainKey = map?['apiKey'] ?? '';
      if (plainKey.isNotEmpty && await _keys.write(p.name, plainKey)) {
        map!.remove('apiKey');
        migrated = true;
      }

      configs[p] = ChatProviderConfig(
        apiKey: plainKey.isNotEmpty ? plainKey : await _keys.read(p.name),
        model: model,
        endpoint: endpoint.isEmpty ? _service.defaultEndpoint(p) : endpoint,
      );
    }
    if (migrated) await _prefs.saveChatProviderConfigs(saved);

    final provider = ChatProvider.values.firstWhere(
      (p) => p.name == savedProvider,
      orElse: () => ChatProvider.local,
    );
    return (provider, configs);
  }

  /// Renvoie false si une clé n'a pas pu être enregistrée de façon sécurisée.
  Future<bool> save(
    ChatProvider provider,
    Map<ChatProvider, ChatProviderConfig> configs,
  ) async {
    var keysSaved = true;
    for (final MapEntry(key: p, value: config) in configs.entries) {
      if (p == ChatProvider.local) continue;
      final ok = await _keys.write(p.name, config.apiKey);
      if (!ok && config.apiKey.isNotEmpty) keysSaved = false;
    }
    await _prefs.saveChatProvider(provider.name);
    await _prefs.saveChatProviderConfigs({
      for (final MapEntry(key: p, value: config) in configs.entries)
        p.name: {'model': config.model, 'endpoint': config.endpoint},
    });
    return keysSaved;
  }
}
