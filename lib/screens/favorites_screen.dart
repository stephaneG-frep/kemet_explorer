import 'package:flutter/material.dart';

import '../data/gods_data.dart';
import '../data/pharaohs_data.dart';
import '../widgets/info_card.dart';
import 'detail_screen.dart';
import 'mythology_screen.dart';
import 'pharaohs_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  final Set<String> favorites;
  final Future<void> Function(String id) onToggleFavorite;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  Future<void> _toggle(String id) async {
    await widget.onToggleFavorite(id);
    if (mounted) setState(() {});
  }

  void _open(DetailScreen detail) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => detail));

  @override
  Widget build(BuildContext context) {
    final gods = godsData.where((g) => widget.favorites.contains(g.id));
    final pharaohs = pharaohsData.where((p) => widget.favorites.contains(p.id));
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: gods.isEmpty && pharaohs.isEmpty
          ? const _EmptyFavorites()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (gods.isNotEmpty) ...[
                  Text('Dieux et déesses', style: titleStyle),
                  const SizedBox(height: 6),
                  for (final god in gods)
                    InfoCard(
                      title: god.name,
                      subtitle: god.role,
                      icon: Icons.favorite,
                      onTap: () => _open(
                        buildGodDetail(
                          god,
                          isFavorite: true,
                          onFavoriteToggle: () => _toggle(god.id),
                        ),
                      ),
                    ),
                  const SizedBox(height: 14),
                ],
                if (pharaohs.isNotEmpty) ...[
                  Text('Pharaons et reines', style: titleStyle),
                  const SizedBox(height: 6),
                  for (final p in pharaohs)
                    InfoCard(
                      title: p.name,
                      subtitle: '${p.era} • ${p.role}',
                      icon: Icons.favorite,
                      onTap: () => _open(
                        buildPharaohDetail(
                          p,
                          isFavorite: true,
                          onFavoriteToggle: () => _toggle(p.id),
                        ),
                      ),
                    ),
                ],
              ],
            ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.favorite_border, size: 48),
            const SizedBox(height: 12),
            Text(
              'Aucun favori pour le moment',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            const Text(
              'Ouvre la fiche d’un dieu ou d’un pharaon et touche le cœur.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
