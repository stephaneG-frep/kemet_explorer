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
    List<ChatTurn> history = const [],
  }) => service.reply(
    provider: provider,
    history: history,
    message: 'Qui est Râ ?',
    config: ChatProviderConfig(
      apiKey: key,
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

  for (final provider in [ChatProvider.openai, ChatProvider.mistral]) {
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
    });
  }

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
