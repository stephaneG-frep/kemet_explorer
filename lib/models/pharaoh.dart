class Pharaoh {
  const Pharaoh({
    required this.id,
    required this.name,
    required this.era,
    required this.dynasty,
    required this.startYear,
    required this.role,
    required this.facts,
    required this.imagePath,
    this.imageSourceUrl,
  });

  final String id;
  final String name;
  final String era;
  final String dynasty;

  /// Début (approximatif) du règne ou de l’activité; négatif avant J.-C.
  final int startYear;
  final String role;
  final List<String> facts;
  final String imagePath;
  final String? imageSourceUrl;
}
