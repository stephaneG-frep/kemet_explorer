import 'dart:async';
import 'dart:convert';
import 'dart:io';

enum ChatProvider { openai, anthropic, google, mistral, local }

class ChatProviderConfig {
  const ChatProviderConfig({
    this.apiKey = '',
    this.model = '',
    this.endpoint = '',
  });

  final String apiKey;
  final String model;
  final String endpoint;
}

/// Un message déjà échangé, renvoyé au modèle pour qu'il suive la conversation.
class ChatTurn {
  const ChatTurn({required this.text, required this.isUser});

  final String text;
  final bool isUser;
}

/// Erreur dont le message, en français, peut être affiché tel quel.
class ChatbotException implements Exception {
  const ChatbotException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ChatbotService {
  static const _systemPrompt =
      'Tu es un guide pédagogique de l’Égypte antique. '
      'Réponds en français, clair et simple, en quelques phrases.';
  static const _timeout = Duration(seconds: 90);

  String providerName(ChatProvider p) => switch (p) {
    ChatProvider.openai => 'OpenAI',
    ChatProvider.anthropic => 'Anthropic',
    ChatProvider.google => 'Google',
    ChatProvider.mistral => 'Mistral',
    ChatProvider.local => 'Local (hors ligne)',
  };

  String defaultModel(ChatProvider p) => switch (p) {
    ChatProvider.openai => 'gpt-6-luna',
    ChatProvider.anthropic => 'claude-opus-5-6',
    ChatProvider.google => 'gemini-3.8-flash',
    ChatProvider.mistral => 'mistral-large-latest',
    ChatProvider.local => 'kemet-local',
  };

  String defaultEndpoint(ChatProvider p) => switch (p) {
    ChatProvider.openai => 'https://api.openai.com/v1/chat/completions',
    ChatProvider.anthropic => 'https://api.anthropic.com/v1/messages',
    ChatProvider.google =>
      'https://generativelanguage.googleapis.com/v1beta/models',
    ChatProvider.mistral => 'https://api.mistral.ai/v1/chat/completions',
    ChatProvider.local => '',
  };

  /// Lève une [ChatbotException] si le fournisseur ne peut pas répondre.
  Future<String> reply({
    required ChatProvider provider,
    required String message,
    required ChatProviderConfig config,
    List<ChatTurn> history = const [],
  }) async {
    final input = message.trim();
    if (input.isEmpty) return '';
    if (provider == ChatProvider.local) {
      return _kemetReply(input.toLowerCase());
    }

    final apiKey = config.apiKey.trim();
    if (apiKey.isEmpty) {
      throw ChatbotException(
        'Aucune clé API pour ${providerName(provider)}. Ajoute-la dans les '
        'réglages, ou choisis « Local (hors ligne) ».',
      );
    }
    final model = config.model.isEmpty ? defaultModel(provider) : config.model;
    final endpoint = config.endpoint.isEmpty
        ? defaultEndpoint(provider)
        : config.endpoint;

    final turns = [...history, ChatTurn(text: input, isUser: true)];
    final answer = await switch (provider) {
      ChatProvider.anthropic => _callAnthropic(turns, apiKey, model, endpoint),
      ChatProvider.google => _callGoogle(turns, apiKey, model, endpoint),
      _ => _callChatCompletions(turns, apiKey, model, endpoint),
    };
    if (answer.trim().isEmpty) {
      throw const ChatbotException(
        'Le modèle n’a renvoyé aucun texte. Reformule ta question.',
      );
    }
    return answer.trim();
  }

  List<Map<String, String>> _messages(List<ChatTurn> turns) => [
    for (final turn in turns)
      {'role': turn.isUser ? 'user' : 'assistant', 'content': turn.text},
  ];

  /// Format commun à OpenAI et Mistral.
  Future<String> _callChatCompletions(
    List<ChatTurn> turns,
    String apiKey,
    String model,
    String endpoint,
  ) async {
    final json = await _postJson(
      url: endpoint,
      headers: {'Authorization': 'Bearer $apiKey'},
      payload: {
        'model': model,
        'messages': [
          {'role': 'system', 'content': _systemPrompt},
          ..._messages(turns),
        ],
      },
    );
    if (json case {
      'choices': [{'message': {'content': final String text}}, ...],
    }) {
      return text;
    }
    return '';
  }

  Future<String> _callAnthropic(
    List<ChatTurn> turns,
    String apiKey,
    String model,
    String endpoint,
  ) async {
    // Options propres au modèle par défaut: d'autres modèles les refusent.
    final isDefault = model == defaultModel(ChatProvider.anthropic);
    final json = await _postJson(
      url: endpoint,
      headers: {
        'x-api-key': apiKey,
        'anthropic-version': '2026-10-21',
        if (isDefault) 'anthropic-beta': 'server-side-fallback-2026-07-01',
      },
      payload: {
        'model': model,
        'max_tokens': 16000,
        'system': _systemPrompt,
        'messages': _messages(turns),
        if (isDefault) ...{
          'output_config': {'effort': 'low'},
          'fallbacks': 'default',
        },
      },
    );
    if (json['stop_reason'] == 'refusal') {
      throw const ChatbotException(
        'Le modèle a refusé de répondre. Reformule ta question.',
      );
    }
    return _joinTexts(json['content'], (b) => b['type'] == 'text');
  }

  Future<String> _callGoogle(
    List<ChatTurn> turns,
    String apiKey,
    String model,
    String endpoint,
  ) async {
    final json = await _postJson(
      url: '$endpoint/$model:generateContent',
      // Dans un en-tête plutôt que dans l'adresse, souvent journalisée.
      headers: {'x-goog-api-key': apiKey},
      payload: {
        'systemInstruction': {
          'parts': [
            {'text': _systemPrompt},
          ],
        },
        'contents': [
          for (final turn in turns)
            {
              'role': turn.isUser ? 'user' : 'model',
              'parts': [
                {'text': turn.text},
              ],
            },
        ],
      },
    );
    if (json case {
      'candidates': [{'content': {'parts': final List<dynamic> parts}}, ...],
    }) {
      return _joinTexts(parts, (part) => part['thought'] != true);
    }
    return '';
  }

  String _joinTexts(Object? blocks, bool Function(Map<dynamic, dynamic>) keep) {
    if (blocks is! List) return '';
    return blocks
        .whereType<Map<dynamic, dynamic>>()
        .where(keep)
        .map((b) => b['text'])
        .whereType<String>()
        .join();
  }

  Uri _parseEndpoint(String url) {
    final uri = Uri.tryParse(url);
    final isLocalhost = uri?.host == 'localhost' || uri?.host == '127.0.0.1';
    if (uri == null ||
        uri.host.isEmpty ||
        !(uri.isScheme('https') || (uri.isScheme('http') && isLocalhost))) {
      throw const ChatbotException(
        'Adresse (endpoint) invalide: elle doit commencer par https://.',
      );
    }
    return uri;
  }

  Future<Map<String, dynamic>> _postJson({
    required String url,
    required Map<String, String> headers,
    required Map<String, dynamic> payload,
  }) async {
    final uri = _parseEndpoint(url);
    HttpClient? client;
    try {
      client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
      final (status, body) = await _send(
        client,
        uri,
        headers,
        payload,
      ).timeout(_timeout);
      if (status < 200 || status >= 300) throw _errorFor(status, body);
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } on ChatbotException {
      rethrow;
    } on TimeoutException {
      throw const ChatbotException(
        'Le service met trop de temps à répondre. Réessaie plus tard.',
      );
    } on IOException {
      throw const ChatbotException(
        'Connexion impossible. Vérifie Internet et l’adresse (endpoint).',
      );
    } on FormatException {
      throw const ChatbotException(
        'Réponse illisible. Vérifie l’adresse (endpoint) et la clé API.',
      );
    } on UnsupportedError {
      throw const ChatbotException(
        'Le chatbot en ligne n’est pas disponible dans un navigateur.',
      );
    } finally {
      client?.close(force: true);
    }
  }

  Future<(int, String)> _send(
    HttpClient client,
    Uri uri,
    Map<String, String> headers,
    Map<String, dynamic> payload,
  ) async {
    final request = await client.postUrl(uri);
    // Une redirection pourrait transmettre la clé à un autre serveur.
    request.followRedirects = false;
    request.headers.contentType = ContentType.json;
    headers.forEach(request.headers.set);
    request.add(utf8.encode(jsonEncode(payload)));
    final response = await request.close();
    return (response.statusCode, await utf8.decodeStream(response));
  }

  ChatbotException _errorFor(int status, String body) {
    final reason = switch (status) {
      401 || 403 => 'Clé API refusée. Vérifie-la dans les réglages.',
      404 => 'Modèle ou adresse introuvable. Vérifie les réglages.',
      429 => 'Limite d’utilisation ou crédit atteint. Réessaie plus tard.',
      >= 500 => 'Le service est indisponible. Réessaie plus tard.',
      _ => 'Demande refusée par le service.',
    };
    // Sur 401/403, le détail peut contenir une partie de la clé.
    final detail = status == 401 || status == 403 ? '' : _errorDetail(body);
    return ChatbotException(
      '$reason (erreur $status)${detail.isEmpty ? '' : '\n$detail'}',
    );
  }

  String _errorDetail(String body) {
    try {
      final text = switch (jsonDecode(body)) {
        {'error': {'message': final String m}} => m,
        {'message': final String m} => m,
        _ => '',
      };
      return text.length > 200 ? '${text.substring(0, 200)}…' : text;
    } on FormatException {
      return '';
    }
  }

  String _kemetReply(String input) {
    if (input.contains('osiris') || input.contains('isis')) {
      return 'Le mythe d’Osiris raconte mort, renaissance et légitimité royale. Veux-tu une version courte ou détaillée ?';
    }
    if (input.contains('anubis') || input.contains('momif')) {
      return 'Anubis est lié à l’embaumement et à la pesée du cœur. La momification protège le corps pour l’au-delà.';
    }
    if (input.contains('rams') || input.contains('pharaon')) {
      return 'Tu peux explorer la page Pharaons: elle est triée chronologiquement et filtrable par dynastie.';
    }
    if (input.contains('pyram') || input.contains('gizeh')) {
      return 'Les pyramides de Gizeh datent de la IVe dynastie: Khéops, Khéphren et Mykérinos.';
    }
    if (input.contains('rite') || input.contains('funéra')) {
      return 'Les rites funéraires évoluent de la fosse prédynastique au tombeau royal décoré (Vallée des Rois).';
    }
    if (input.contains('bonjour') || input.contains('salut')) {
      return 'Bonjour. Pose-moi une question sur dieux, pharaons, monuments, rites funéraires ou chronologie.';
    }
    return 'Je peux t’expliquer la mythologie, les pharaons, les monuments, la chronologie ou les rites funéraires. Que veux-tu découvrir ?';
  }
}
