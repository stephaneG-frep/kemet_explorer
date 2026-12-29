import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/image_credits.dart';
import '../services/audio_narration_service.dart';
import '../widgets/section_title.dart';
import 'gallery_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    this.extraLines = const [],
    this.imagePath,
    this.imageSourceUrl,
    this.galleryImages = const [],
    this.galleryTitles = const [],
    this.galleryIndex = 0,
    this.globalGalleryImages = const [],
    this.globalGalleryTitles = const [],
    this.globalGalleryIndex = 0,
    this.isFavorite = false,
    this.onFavoriteToggle,
  });

  final String title;
  final String subtitle;
  final String description;
  final List<String> extraLines;
  final String? imagePath;
  final String? imageSourceUrl;
  final List<String> galleryImages;
  final List<String> galleryTitles;
  final int galleryIndex;
  final List<String> globalGalleryImages;
  final List<String> globalGalleryTitles;
  final int globalGalleryIndex;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;

  Future<void> _openSource() async {
    if (imageSourceUrl == null) return;
    final uri = Uri.parse(imageSourceUrl!);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kemet Explorer'),
        actions: [
          if (galleryImages.isNotEmpty)
            IconButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GalleryScreen(
                    images: galleryImages,
                    titles: galleryTitles,
                    initialIndex: galleryIndex,
                  ),
                ),
              ),
              icon: const Icon(Icons.photo_library_outlined),
              tooltip: 'Galerie de la section',
            ),
          if (imageSourceUrl != null)
            IconButton(
              onPressed: _openSource,
              icon: const Icon(Icons.link_rounded),
            ),
          _NarrationButton(text: '$title. $subtitle. $description'),
          if (onFavoriteToggle != null)
            _FavoriteButton(
              initialValue: isFavorite,
              onToggle: onFavoriteToggle!,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionTitle(title: title, subtitle: subtitle),
          const SizedBox(height: 14),
          if (imagePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 250,
                child: _AssetImageWithFallback(imagePath: imagePath!),
              ),
            ),
          if (imageCredits[imagePath] case final credit?)
            _ImageCreditLine(credit: credit),
          const SizedBox(height: 14),
          if (globalGalleryImages.isNotEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => GalleryScreen(
                      images: globalGalleryImages,
                      titles: globalGalleryTitles,
                      initialIndex: globalGalleryIndex,
                    ),
                  ),
                ),
                icon: const Icon(Icons.collections_rounded),
                label: const Text('Ouvrir dans la galerie globale'),
              ),
            ),
          if (globalGalleryImages.isNotEmpty) const SizedBox(height: 10),
          _LearningCard(
            title: 'Essentiel',
            text: description,
            icon: Icons.lightbulb_outline_rounded,
          ),
          const SizedBox(height: 10),
          _LearningCard(
            title: 'Anecdote',
            text: extraLines.isNotEmpty
                ? extraLines.first
                : 'Un détail marquant: $subtitle',
            icon: Icons.auto_awesome_rounded,
          ),
          const SizedBox(height: 10),
          _LearningCard(
            title: 'À retenir',
            text: '$title est un repère clé pour comprendre l’Égypte antique.',
            icon: Icons.bookmark_added_outlined,
          ),
          if (extraLines.length > 1) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: extraLines
                      .skip(1)
                      .map(
                        (line) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('• $line'),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Auteur et licence de la photo; l'appui ouvre sa page d'origine.
class _ImageCreditLine extends StatelessWidget {
  const _ImageCreditLine({required this.credit});

  final ImageCredit credit;

  void _open(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final style = TextButton.styleFrom(
      textStyle: Theme.of(context).textTheme.bodySmall,
    );
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        TextButton(
          style: style,
          onPressed: () => _open(credit.pageUrl),
          child: Text(
            'Image: ${credit.author}, Wikimedia Commons (réduite)',
            textAlign: TextAlign.center,
          ),
        ),
        TextButton(
          style: style,
          onPressed: credit.licenseUrl == null
              ? null
              : () => _open(credit.licenseUrl!),
          child: Text('Licence: ${credit.license}'),
        ),
      ],
    );
  }
}

/// Lance ou arrête la lecture, et la coupe quand on quitte la fiche.
class _NarrationButton extends StatefulWidget {
  const _NarrationButton({required this.text});

  final String text;

  @override
  State<_NarrationButton> createState() => _NarrationButtonState();
}

class _NarrationButtonState extends State<_NarrationButton> {
  final narration = AudioNarrationService.instance;

  Future<void> _start() async {
    final available = await narration.speak(widget.text);
    if (available || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('La lecture audio n’est pas disponible ici.'),
      ),
    );
  }

  @override
  void dispose() {
    narration.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: narration.speaking,
      builder: (context, speaking, _) => IconButton(
        onPressed: speaking ? narration.stop : _start,
        tooltip: speaking ? 'Arrêter la lecture' : 'Écouter la fiche',
        icon: Icon(
          speaking ? Icons.stop_circle_rounded : Icons.volume_up_rounded,
        ),
      ),
    );
  }
}

/// Garde son propre état: la fiche est une route séparée, que le setState de
/// l'écran appelant ne reconstruit pas.
class _FavoriteButton extends StatefulWidget {
  const _FavoriteButton({required this.initialValue, required this.onToggle});

  final bool initialValue;
  final VoidCallback onToggle;

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton> {
  late bool _isFavorite = widget.initialValue;

  void _toggle() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onToggle();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggle,
      tooltip: _isFavorite ? 'Retirer des favoris' : 'Ajouter aux favoris',
      icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
    );
  }
}

class _AssetImageWithFallback extends StatelessWidget {
  const _AssetImageWithFallback({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ByteData>(
      future: rootBundle.load(imagePath),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data!.lengthInBytes > 400) {
          return Container(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 3,
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          );
        }
        return const _ImageFallback(title: 'Image à ajouter');
      },
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3B5F), Color(0xFF3FBFBF), Color(0xFFC9A227)],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.photo_library_rounded,
              size: 44,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LearningCard extends StatelessWidget {
  const _LearningCard({
    required this.title,
    required this.text,
    required this.icon,
  });

  final String title;
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 5),
                  Text(text),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
