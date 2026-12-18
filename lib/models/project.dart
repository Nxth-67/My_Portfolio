/// A portfolio project card. Add entries in `portfolio_data.dart` to replace
/// the "Projects coming soon" placeholder with real project cards.
class Project {
  const Project({
    required this.name,
    required this.description,
    required this.technologies,
    required this.contribution,
    this.imageAsset,
    this.githubUrl,
    this.demoUrl,
  });

  final String name;
  final String description;
  final List<String> technologies;

  /// What you personally built or contributed.
  final String contribution;

  /// Optional image inside `assets/images/`.
  final String? imageAsset;
  final String? githubUrl;
  final String? demoUrl;
}
