import 'package:url_launcher/url_launcher.dart';

/// On the web, Flutter serves every pubspec asset under `assets/<assetKey>`.
/// Resolving against [Uri.base] respects the configured `--base-href`
/// (for example `/my_portfolio/` on GitHub Pages).
Future<bool> openResume({
  required String assetPath,
  required String fileName,
}) async {
  final Uri url = Uri.base.resolve('assets/$assetPath');
  try {
    return await launchUrl(url, webOnlyWindowName: '_blank');
  } catch (_) {
    return false;
  }
}
