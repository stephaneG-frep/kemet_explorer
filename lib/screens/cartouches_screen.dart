import 'package:flutter/material.dart';

/// Signes d’après les titulatures de Wikipédia, mis bout à bout: sur les
/// monuments, ils sont regroupés en petits carrés.
const cartouchesData = [
  CartoucheItem(
    name: 'Narmer',
    kind: 'Nom d’Horus',
    royalName: 'Narmer',
    transliteration: 'nꜥr-mr',
    hieroglyphs: '𓍋',
    era: 'Période thinite',
    note:
        'Le signe du poisson-chat (nꜥr), qui précède ce ciseau (mr), manque dans les polices courantes.',
  ),
  CartoucheItem(
    name: 'Djéser',
    kind: 'Nom d’Horus',
    royalName: 'Netjerikhet',
    transliteration: 'nṯrj-ẖt',
    hieroglyphs: '𓊹𓂋𓄡',
    era: 'Ancien Empire',
  ),
  CartoucheItem(
    name: 'Khéops',
    kind: 'Nom de naissance',
    royalName: 'Khoufou',
    transliteration: 'ḫwfw',
    hieroglyphs: '𓐍𓅱𓆑𓅱',
    era: 'Ancien Empire',
  ),
  CartoucheItem(
    name: 'Khéphren',
    kind: 'Nom de naissance',
    royalName: 'Khafrê',
    transliteration: 'ḫꜥ.f-rꜥ',
    hieroglyphs: '𓇳𓈍𓆑',
    era: 'Ancien Empire',
  ),
  CartoucheItem(
    name: 'Mykérinos',
    kind: 'Nom de naissance',
    royalName: 'Menkaourê',
    transliteration: 'mn-kꜣw-rꜥ',
    hieroglyphs: '𓇳𓏠𓂓𓂓𓂓',
    era: 'Ancien Empire',
  ),
  CartoucheItem(
    name: 'Pépi Ier',
    kind: 'Nom de naissance',
    royalName: 'Pépi',
    transliteration: 'ppy',
    hieroglyphs: '𓊪𓊪𓇋𓇋',
    era: 'Ancien Empire',
  ),
  CartoucheItem(
    name: 'Sésostris III',
    kind: 'Nom de trône',
    royalName: 'Khakaourê',
    transliteration: 'ḫꜥ-kꜣw-rꜥ',
    hieroglyphs: '𓇳𓈍𓂓𓂓𓂓',
    era: 'Moyen Empire',
  ),
  CartoucheItem(
    name: 'Amenemhat III',
    kind: 'Nom de trône',
    royalName: 'Nimaâtrê',
    transliteration: 'nj-mꜣꜥt-rꜥ',
    hieroglyphs: '𓇳𓈖𓁦',
    era: 'Moyen Empire',
  ),
  CartoucheItem(
    name: 'Hatchepsout',
    kind: 'Nom de trône',
    royalName: 'Maâtkarê',
    transliteration: 'mꜣꜥt-kꜣ-rꜥ',
    hieroglyphs: '𓇳𓁦𓂓',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Thoutmôsis III',
    kind: 'Nom de trône',
    royalName: 'Menkhéperrê',
    transliteration: 'mn-ḫpr-rꜥ',
    hieroglyphs: '𓇳𓏠𓆣',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Amenhotep III',
    kind: 'Nom de trône',
    royalName: 'Nebmaâtrê',
    transliteration: 'nb-mꜣꜥt-rꜥ',
    hieroglyphs: '𓇳𓁦𓎟',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Akhenaton',
    kind: 'Nom de trône',
    royalName: 'Néferkhéperourê Ouâenrê',
    transliteration: 'nfr-ḫprw-rꜥ wꜥ-n-rꜥ',
    hieroglyphs: '𓇳𓄤𓆣𓏪𓇳𓌡𓈖',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Toutânkhamon',
    kind: 'Nom de trône',
    royalName: 'Nebkhéperourê',
    transliteration: 'nb-ḫprw-rꜥ',
    hieroglyphs: '𓇳𓆣𓏥𓎟',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Séthi Ier',
    kind: 'Nom de trône',
    royalName: 'Menmaâtrê',
    transliteration: 'mn-mꜣꜥt-rꜥ',
    hieroglyphs: '𓇳𓁦𓏠',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Mérenptah',
    kind: 'Nom de trône',
    royalName: 'Baenrê Merynetjerou',
    transliteration: 'bꜣ-n-rꜥ mry-nṯrw',
    hieroglyphs: '𓇳𓃞𓈖𓈘𓊹𓊹𓊹',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Ramsès II',
    kind: 'Nom de trône',
    royalName: 'Ousermaâtrê Setepenrê',
    transliteration: 'wsr-mꜣꜥt-rꜥ stp.n-rꜥ',
    hieroglyphs: '𓇳𓄊𓁦𓇳𓍉𓈖',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Ramsès III',
    kind: 'Nom de trône',
    royalName: 'Ousermaâtrê Meryamon',
    transliteration: 'wsr-mꜣꜥt-rꜥ mry-jmn',
    hieroglyphs: '𓇳𓄊𓁦𓈘𓇋𓏠𓈖',
    era: 'Nouvel Empire',
  ),
  CartoucheItem(
    name: 'Sheshonq Ier',
    kind: 'Nom de trône',
    royalName: 'Hedjkhéperrê Setepenrê',
    transliteration: 'ḥḏ-ḫpr-rꜥ stp.n-rꜥ',
    hieroglyphs: '𓇳𓋑𓆣𓇳𓍉𓈖',
    era: 'Troisième Période intermédiaire',
  ),
  CartoucheItem(
    name: 'Psammétique Ier',
    kind: 'Nom de trône',
    royalName: 'Ouahibrê',
    transliteration: 'wꜣḥ-jb-rꜥ',
    hieroglyphs: '𓇳𓎝𓄣',
    era: 'Basse époque',
  ),
  CartoucheItem(
    name: 'Néchao II',
    kind: 'Nom de trône',
    royalName: 'Ouhemibrê',
    transliteration: 'wḥm-jb-rꜥ',
    hieroglyphs: '𓇳𓄙𓄣',
    era: 'Basse époque',
  ),
  CartoucheItem(
    name: 'Nectanébo II',
    kind: 'Nom de trône',
    royalName: 'Senedjemibrê',
    transliteration: 'snḏm-jb-rꜥ',
    hieroglyphs: '𓁚𓋴𓇛𓄣',
    era: 'Basse époque',
    note: 'Début du nom: le cartouche complet ajoute « choisi d’Onouris ».',
  ),
  CartoucheItem(
    name: 'Ptolémée Ier',
    kind: 'Nom de naissance',
    royalName: 'Ptolémée',
    transliteration: 'ptwlmys',
    hieroglyphs: '𓊪𓏏𓍯𓃭𓐝𓇋𓇋𓋴',
    era: 'Ptolémaïque',
    note: 'Un nom grec, écrit avec des signes-sons.',
  ),
  CartoucheItem(
    name: 'Cléopâtre VII',
    kind: 'Nom de naissance',
    royalName: 'Cléopâtre',
    transliteration: 'qlwpdrt',
    hieroglyphs: '𓈎𓃭𓇋𓍯𓊪𓄿𓂧𓂋𓏏𓄿𓆇',
    era: 'Ptolémaïque',
    note: 'Un nom grec, écrit avec des signes-sons.',
  ),
];

class CartouchesScreen extends StatefulWidget {
  const CartouchesScreen({super.key});

  @override
  State<CartouchesScreen> createState() => _CartouchesScreenState();
}

class _CartouchesScreenState extends State<CartouchesScreen> {
  String query = '';
  String selectedEra = 'Toutes';

  @override
  Widget build(BuildContext context) {
    final eras = <String>{
      'Toutes',
      ...cartouchesData.map((e) => e.era),
    }.toList();
    final filtered = cartouchesData.where((c) {
      final q = query.toLowerCase();
      final matchesQuery =
          c.name.toLowerCase().contains(q) ||
          c.royalName.toLowerCase().contains(q) ||
          c.transliteration.toLowerCase().contains(q);
      final matchesEra = selectedEra == 'Toutes' || c.era == selectedEra;
      return matchesQuery && matchesEra;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kemet Explorer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Rechercher un cartouche...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: eras
                    .map(
                      (era) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(era),
                          selected: selectedEra == era,
                          onSelected: (_) => setState(() => selectedEra = era),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(item.era),
                          Text('${item.kind}: ${item.royalName}'),
                          const SizedBox(height: 10),
                          _CartoucheGlyph(
                            name: item.hieroglyphs,
                            isSerekh: item.isSerekh,
                          ),
                          const SizedBox(height: 8),
                          Text('Translittération: ${item.transliteration}'),
                          if (item.isSerekh)
                            const Text(
                              'Ce nom s’écrit dans un serekh (façade de palais), pas dans un cartouche.',
                            ),
                          if (item.note != null) Text(item.note!),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartoucheGlyph extends StatelessWidget {
  const _CartoucheGlyph({required this.name, required this.isSerekh});

  final String name;
  final bool isSerekh;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CartouchePainter(
        color: Theme.of(context).colorScheme.primary,
        isSerekh: isSerekh,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Center(
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 32, height: 1.1),
          ),
        ),
      ),
    );
  }
}

class _CartouchePainter extends CustomPainter {
  const _CartouchePainter({required this.color, required this.isSerekh});

  final Color color;
  final bool isSerekh;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;

    if (isSerekh) {
      final frame = Rect.fromLTWH(6, 4, size.width - 12, size.height - 8);
      canvas.drawRect(frame, stroke);
      for (var x = frame.left + 8; x < frame.right; x += 8) {
        canvas.drawLine(
          Offset(x, frame.bottom - 8),
          Offset(x, frame.bottom),
          stroke,
        );
      }
      return;
    }

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(6, 4, size.width - 24, size.height - 8),
      Radius.circular(size.height / 2),
    );
    canvas.drawRRect(rect, stroke);

    canvas.drawLine(
      Offset(size.width - 12, 8),
      Offset(size.width - 12, size.height - 8),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _CartouchePainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.isSerekh != isSerekh;
  }
}

class CartoucheItem {
  const CartoucheItem({
    required this.name,
    required this.kind,
    required this.royalName,
    required this.transliteration,
    required this.hieroglyphs,
    required this.era,
    this.note,
  });

  final String name;
  final String kind;
  final String royalName;
  final String transliteration;
  final String hieroglyphs;
  final String era;
  final String? note;

  bool get isSerekh => kind == 'Nom d’Horus';
}
