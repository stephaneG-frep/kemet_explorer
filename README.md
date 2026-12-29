# Kemet Explorer

Application Flutter, en français, pour découvrir l’Égypte antique.

## Contenu

- **Mythologie et pharaons** : fiches illustrées, filtres par dynastie, favoris, lecture audio
- **Monuments, découvertes, rites funéraires** et frises chronologiques
- **Écritures et cartouches** : signes, noms royaux et translittération
- **Quiz** avec meilleur score
- **Chatbot** : réponses simples hors ligne, ou réponses d’une IA en ligne avec votre propre clé API (OpenAI, Anthropic, Google, Mistral, Grok, DeepSeek, Perplexity, OpenRouter, Groq, Cohere, Kimi, GLM, ou tout service compatible OpenAI)

## Lancer l’application

Il faut [Flutter](https://docs.flutter.dev/get-started/install) et un appareil ou un émulateur.

```bash
flutter pub get
flutter run
```

Sur un téléphone Android, en version finale : `flutter run --release`.

## Vérifier le code

```bash
flutter analyze
flutter test
```

## Chatbot

Sans clé, le chatbot reste en mode « Local (hors ligne) ». Pour un fournisseur en ligne, ajoutez votre clé dans les réglages du chatbot : elle est gardée dans le stockage sécurisé de l’appareil. N’écrivez jamais une clé dans le code.

## Organisation

| Dossier | Contenu |
|---|---|
| `lib/data` | Textes, dates, quiz et crédits des images |
| `lib/screens` | Écrans |
| `lib/services` | Chatbot, lecture audio, favoris, réglages |
| `lib/widgets` | Éléments partagés |
| `test` | Tests automatiques |

## Images

Les photos venant de Wikimedia Commons sont créditées dans `lib/data/image_credits.dart` et sous l’image dans l’application. L’origine des autres images reste à documenter.
