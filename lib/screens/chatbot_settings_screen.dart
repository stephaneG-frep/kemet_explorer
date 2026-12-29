import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/chat_config_repository.dart';
import '../services/chatbot_service.dart';

class ChatbotSettingsScreen extends StatefulWidget {
  const ChatbotSettingsScreen({
    super.key,
    required this.repository,
    required this.provider,
    required this.configs,
    required this.onSaved,
  });

  final ChatConfigRepository repository;
  final ChatProvider provider;
  final Map<ChatProvider, ChatProviderConfig> configs;
  final void Function(ChatProvider, Map<ChatProvider, ChatProviderConfig>)
  onSaved;

  @override
  State<ChatbotSettingsScreen> createState() => _ChatbotSettingsScreenState();
}

class _ChatbotSettingsScreenState extends State<ChatbotSettingsScreen> {
  final apiKeyController = TextEditingController();
  final modelController = TextEditingController();
  final endpointController = TextEditingController();
  late ChatProvider provider = widget.provider;
  late final configs = {...widget.configs};
  bool keyVisible = false;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    _showConfig();
  }

  void _showConfig() {
    final config = configs[provider] ?? const ChatProviderConfig();
    apiKeyController.text = config.apiKey;
    modelController.text = config.model;
    endpointController.text = config.endpoint;
    keyVisible = false;
  }

  void _keepEdits() {
    if (provider == ChatProvider.local) return;
    final model = modelController.text.trim();
    final endpoint = endpointController.text.trim();
    configs[provider] = ChatProviderConfig(
      apiKey: apiKeyController.text.trim(),
      model: model.isEmpty ? provider.model : model,
      endpoint: endpoint.isEmpty ? provider.endpoint : endpoint,
    );
  }

  Future<void> _save() async {
    _keepEdits();
    setState(() => saving = true);
    final keysSaved = await widget.repository.save(provider, configs);
    widget.onSaved(provider, configs);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          keysSaved
              ? 'Réglages enregistrés.'
              : 'Stockage sécurisé indisponible: la clé sera oubliée à la '
                    'fermeture de la page.',
        ),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    apiKeyController.dispose();
    modelController.dispose();
    endpointController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 12);
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages du chatbot')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<ChatProvider>(
            initialValue: provider,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Fournisseur',
              prefixIcon: Icon(Icons.hub_rounded),
            ),
            items: [
              for (final p in ChatProvider.values)
                DropdownMenuItem(value: p, child: Text(p.label)),
            ],
            onChanged: (value) {
              if (value == null) return;
              _keepEdits();
              setState(() {
                provider = value;
                _showConfig();
              });
            },
          ),
          gap,
          if (provider == ChatProvider.local)
            const Text(
              'Réponses simples, sans Internet ni clé API.',
              textAlign: TextAlign.center,
            )
          else ...[
            if (provider == ChatProvider.custom)
              const Text(
                'Pour tout service au format « chat completions » d’OpenAI. '
                'La clé est facultative si le service n’en demande pas.',
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => launchUrl(
                    Uri.parse(provider.keyUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: const Text('Obtenir une clé API'),
                ),
              ),
            gap,
            TextField(
              controller: apiKeyController,
              obscureText: !keyVisible,
              enableSuggestions: false,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: 'Clé API',
                helperText: 'Enregistrée dans le stockage sécurisé.',
                prefixIcon: const Icon(Icons.key_rounded),
                suffixIcon: IconButton(
                  tooltip: keyVisible ? 'Masquer la clé' : 'Afficher la clé',
                  icon: Icon(
                    keyVisible
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                  ),
                  onPressed: () => setState(() => keyVisible = !keyVisible),
                ),
              ),
            ),
            gap,
            TextField(
              controller: modelController,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: 'Modèle',
                helperText: provider == ChatProvider.perplexity
                    ? 'fast, low, medium, high… ou le nom d’un modèle.'
                    : null,
                prefixIcon: const Icon(Icons.memory_rounded),
              ),
            ),
            gap,
            TextField(
              controller: endpointController,
              autocorrect: false,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                labelText: 'Adresse (endpoint)',
                hintText: provider == ChatProvider.custom
                    ? 'https://…/v1/chat/completions'
                    : null,
                prefixIcon: const Icon(Icons.link_rounded),
              ),
            ),
          ],
          gap,
          FilledButton.icon(
            onPressed: saving ? null : _save,
            icon: const Icon(Icons.save_rounded),
            label: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }
}
