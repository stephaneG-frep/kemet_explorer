import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kemet_explorer/services/chatbot_service.dart';

void main() {
  final service = ChatbotService();
  late HttpServer server;
  late int status;
  late Object answer;
  late HttpHeaders headers;
  late Uri uri;
  late Map<String, dynamic> body;

  setUp(() async {
    HttpOverrides.global = null;
    status = 200;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      headers = request.headers;
      uri = request.uri;
      body = jsonDecode(await utf8.decodeStream(request));
      request.response.statusCode = status;
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode(answer));
      await request.response.close();
    });
  });

  tearDown(() => server.close(force: true));

  Future<String> ask(
    ChatProvider provider, {
    String key = 'cle-test',
    String model = '',
    List<ChatTurn> history = const [],
  }) => service.reply(
    provider: provider,
    history: history,
    message: 'Qui est Râ ?',
    config: ChatProviderConfig(
      apiKey: key,
      model: model,
      endpoint: 'http://127.0.0.1:${server.port}/api',
    ),
  );

  Matcher fails(String text) => throwsA(
    isA<ChatbotException>().having((e) => e.message, 'message', contains(text)),
  );

  group('Mémoire de la conversation', () {
    const history = [
      ChatTurn(text: 'Bonjour', isUser: true),
      ChatTurn(text: 'Bienvenue', isUser: false),
    ];

    for (final provider in [ChatProvider.openai, ChatProvider.anthropic]) {
      test('$provider renvoie les échanges précédents', () async {
        answer = {
          'choices': [
            {
              'message': {'content': 'ok'},
            },
          ],
          'content': [
            {'type': 'text', 'text': 'ok'},
          ],
        };
        await ask(provider, history: history);
        final sent = (body['messages'] as List)
            .where((m) => m['role'] != 'system')
            .map((m) => '${m['role']}: ${m['content']}');
        expect(sent, [
          'user: Bonjour',
          'assistant: Bienvenue',
          'user: Qui est Râ ?',
        ]);
      });
    }

    test('Google renvoie les échanges précédents', () async {
      answer = {
        'candidates': [
          {
            'content': {
              'parts': [
                {'text': 'ok'},
              ],
            },
          },
        ],
      };
      await ask(ChatProvider.google, history: history);
      expect((body['contents'] as List).map((c) => c['role']), [
        'user',
        'model',
        'user',
      ]);
    });
  });

  test('Anthropic: envoie la question et ignore la réflexion', () async {
    answer = {
      'stop_reason': 'end_turn',
      'content': [
        {'type': 'thinking', 'thinking': ''},
        {'type': 'text', 'text': 'Le dieu soleil.'},
      ],
    };
    expect(await ask(ChatProvider.anthropic), 'Le dieu soleil.');
    expect(headers.value('x-api-key'), 'cle-test');
    expect(body['model'], 'claude-opus-5-6');
    expect(body['messages'], [
      {'role': 'user', 'content': 'Qui est Râ ?'},
    ]);
  });

  test('Anthropic: signale un refus', () async {
    answer = {'stop_reason': 'refusal', 'content': <Object>[]};
    await expectLater(ask(ChatProvider.anthropic), fails('refusé'));
  });

  test('Google: la clé n’apparaît pas dans l’adresse', () async {
    answer = {
      'candidates': [
        {
          'content': {
            'parts': [
              {'text': 'Le dieu '},
              {'text': 'soleil.'},
            ],
          },
        },
      ],
    };
    expect(await ask(ChatProvider.google), 'Le dieu soleil.');
    expect(headers.value('x-goog-api-key'), 'cle-test');
    expect(uri.toString(), isNot(contains('cle-test')));
  });

  for (final provider in [
    ChatProvider.openai,
    ChatProvider.mistral,
    ChatProvider.deepseek,
    ChatProvider.openrouter,
    ChatProvider.groq,
    ChatProvider.cohere,
    ChatProvider.kimi,
    ChatProvider.zai,
  ]) {
    test('${provider.name}: lit la réponse', () async {
      answer = {
        'choices': [
          {
            'message': {'content': 'Le dieu soleil.'},
          },
        ],
      };
      expect(await ask(provider), 'Le dieu soleil.');
      expect(headers.value('authorization'), 'Bearer cle-test');
      expect(body['model'], provider.model);
    });
  }

  group('Format Responses', () {
    setUp(() {
      answer = {
        'output': [
          {'type': 'search_results', 'results': <Object>[]},
          {'type': 'reasoning', 'summary': <Object>[]},
          {
            'type': 'message',
            'role': 'assistant',
            'content': [
              {'type': 'output_text', 'text': 'Le dieu soleil.'},
            ],
          },
        ],
      };
    });
    const history = [
      ChatTurn(text: 'Bonjour', isUser: true),
      ChatTurn(text: 'Bienvenue', isUser: false),
    ];

    test('Grok: consigne, mémoire, et rien de conservé en ligne', () async {
      expect(await ask(ChatProvider.grok, history: history), 'Le dieu soleil.');
      expect(headers.value('authorization'), 'Bearer cle-test');
      expect(body['model'], 'grok-4.7');
      expect(body['store'], isFalse);
      expect((body['input'] as List).map((m) => m['role']), [
        'system',
        'user',
        'assistant',
        'user',
      ]);
    });

    test('Perplexity: niveau prêt à l’emploi ou modèle choisi', () async {
      expect(
        await ask(ChatProvider.perplexity, history: history),
        'Le dieu soleil.',
      );
      expect(body['effort'], 'fast');
      expect(body, isNot(contains('model')));
      expect(body['instructions'], contains('Égypte'));
      expect((body['input'] as List).map((m) => m['role']), [
        'user',
        'assistant',
        'user',
      ]);

      await ask(ChatProvider.perplexity, model: 'openai/gpt-6-luna');
      expect(body['model'], 'openai/gpt-6-luna');
      expect(body, isNot(contains('effort')));
    });
  });

  test('Autre service: clé facultative, modèle obligatoire', () async {
    answer = {
      'choices': [
        {
          'message': {'content': 'ok'},
        },
      ],
    };
    expect(await ask(ChatProvider.custom, key: '', model: 'llama'), 'ok');
    expect(headers.value('authorization'), isNull);
    expect(body['model'], 'llama');
    await expectLater(ask(ChatProvider.custom), fails('Indique le modèle'));
  });

  test('Grok: une clé refusée avec le code 400 est reconnue', () async {
    status = 400;
    answer = {
      'code': 'invalid-argument',
      'error': 'Incorrect API key provided: cle-test',
    };
    await expectLater(
      ask(ChatProvider.grok),
      throwsA(
        isA<ChatbotException>()
            .having((e) => e.message, 'message', contains('Clé API refusée'))
            .having((e) => e.message, 'sans clé', isNot(contains('cle-test'))),
      ),
    );
  });

  test('Chaque fournisseur en ligne a des réglages par défaut sûrs', () {
    for (final p in ChatProvider.values) {
      if (p == ChatProvider.local || p == ChatProvider.custom) continue;
      expect(p.model, isNotEmpty, reason: p.name);
      expect(p.endpoint, startsWith('https://'), reason: p.name);
      expect(p.keyUrl, startsWith('https://'), reason: p.name);
    }
  });

  test('Les erreurs du service sont expliquées', () async {
    answer = {
      'error': {'message': 'détail cle-test'},
    };
    status = 401;
    await expectLater(
      ask(ChatProvider.openai),
      throwsA(
        isA<ChatbotException>()
            .having((e) => e.message, 'message', contains('Clé API refusée'))
            .having((e) => e.message, 'sans clé', isNot(contains('cle-test'))),
      ),
    );
    status = 404;
    await expectLater(ask(ChatProvider.openai), fails('Modèle ou adresse'));
    status = 429;
    await expectLater(ask(ChatProvider.openai), fails('Limite'));
    status = 500;
    await expectLater(ask(ChatProvider.openai), fails('indisponible'));
  });

  test('Sans clé, ou avec une adresse non sécurisée, rien n’est envoyé', () {
    expect(ask(ChatProvider.openai, key: ''), fails('Aucune clé API'));
    expect(
      service.reply(
        provider: ChatProvider.openai,
        message: 'Bonjour',
        config: const ChatProviderConfig(
          apiKey: 'cle-test',
          endpoint: 'http://example.com/v1',
        ),
      ),
      fails('https://'),
    );
  });
}
