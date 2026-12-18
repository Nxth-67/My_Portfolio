/// An entry in the top navigation bar.
class NavItem {
  const NavItem({required this.id, required this.label, String? shortLabel})
    : shortLabel = shortLabel ?? label;

  /// Section identifier (also used as the scroll anchor key).
  final String id;

  /// Full label, used in the navigation drawer and footer.
  final String label;

  /// Compact label, used if the desktop bar runs out of room.
  final String shortLabel;
}
