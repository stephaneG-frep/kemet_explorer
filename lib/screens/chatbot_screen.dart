import 'package:flutter/material.dart';

import '../services/chat_config_repository.dart';
import '../services/chatbot_service.dart';
import 'chatbot_settings_screen.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    this.isUser = false,
    this.isError = false,
  });

  final String text;
  final bool isUser;
  final bool isError;
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final service = ChatbotService();
  final repository = ChatConfigRepository();
  final controller = TextEditingController();
  final scrollController = ScrollController();
  static const _welcome = _ChatMessage(
    text:
        'Bienvenue sur le guide Kemet. Pose une question, ou ouvre les réglages pour choisir un fournisseur.',
  );

  /// Dix échanges: assez pour suivre, sans alourdir chaque demande.
  static const _maxTurns = 20;

  final messages = <_ChatMessage>[_welcome];

  /// Échanges réussis avec le fournisseur actuel, renvoyés à chaque question.
  final history = <ChatTurn>[];
  ChatProvider provider = ChatProvider.local;
  Map<ChatProvider, ChatProviderConfig> configs = {};
  bool sending = false;
  bool loadingConfig = true;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final (savedProvider, savedConfigs) = await repository.load();
    if (!mounted) return;
    setState(() {
      provider = savedProvider;
      configs = savedConfigs;
      loadingConfig = false;
    });
  }

  void _newConversation() {
    setState(() {
      history.clear();
      messages
        ..clear()
        ..add(_welcome);
    });
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotSettingsScreen(
          repository: repository,
          provider: provider,
          configs: configs,
          onSaved: (newProvider, newConfigs) {
            if (!mounted) return;
            setState(() {
              // Un fournisseur ne reçoit pas ce qui a été dit à un autre.
              if (newProvider != provider) history.clear();
              provider = newProvider;
              configs = newConfigs;
            });
          },
        ),
      ),
    );
  }

  Future<void> _send() async {
    final text = controller.text.trim();
    if (text.isEmpty || sending) return;

    setState(() {
      messages.add(_ChatMessage(text: text, isUser: true));
      sending = true;
      controller.clear();
    });

    _ChatMessage answer;
    try {
      final reply = await service.reply(
        provider: provider,
        message: text,
        config: configs[provider] ?? const ChatProviderConfig(),
        history: List.of(history),
      );
      answer = _ChatMessage(text: reply);
      history
        ..add(ChatTurn(text: text, isUser: true))
        ..add(ChatTurn(text: reply, isUser: false));
      if (history.length > _maxTurns) {
        history.removeRange(0, history.length - _maxTurns);
      }
    } on ChatbotException catch (e) {
      answer = _ChatMessage(text: e.message, isError: true);
    } catch (_) {
      answer = const _ChatMessage(
        text: 'Erreur inattendue. Vérifie les réglages du chatbot.',
        isError: true,
      );
    }
    if (!mounted) return;
    setState(() {
      messages.add(answer);
      sending = false;
    });

    await Future<void>.delayed(const Duration(milliseconds: 60));
    if (!mounted || !scrollController.hasClients) return;
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text('Chatbot • ${service.providerName(provider)}'),
        actions: [
          IconButton(
            onPressed: sending || messages.length < 2 ? null : _newConversation,
            tooltip: 'Nouvelle conversation',
            icon: const Icon(Icons.add_comment_outlined),
          ),
          IconButton(
            onPressed: loadingConfig || sending ? null : _openSettings,
            tooltip: 'Réglages du chatbot',
            icon: const Icon(Icons.settings_rounded),
          ),
        ],
      ),
      body: loadingConfig
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final m = messages[index];
                      final align = m.isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft;
                      final bg = m.isError
                          ? Theme.of(context).colorScheme.errorContainer
                          : m.isUser
                          ? Theme.of(context).colorScheme.primary
                          : (isDark
                                ? Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHigh
                                : Colors.white);
                      final fg = m.isError
                          ? Theme.of(context).colorScheme.onErrorContainer
                          : m.isUser
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.onSurface;
                      return Align(
                        alignment: align,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          constraints: const BoxConstraints(maxWidth: 320),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(m.text, style: TextStyle(color: fg)),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _send(),
                          decoration: const InputDecoration(
                            hintText: 'Pose une question sur Kemet...',
                            prefixIcon: Icon(Icons.chat_bubble_outline_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: sending ? null : _send,
                        child: sending
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
