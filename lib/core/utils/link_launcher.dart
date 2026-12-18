import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens external links (mailto, GitHub, LinkedIn, Telegram) safely.
abstract final class LinkLauncher {
  static Future<void> open(
    BuildContext context,
    String url, {
    String failureMessage =
        'Could not open this link. Please try again or check your connection.',
  }) async {
    final Uri? uri = Uri.tryParse(url);
    bool opened = false;

    if (uri != null) {
      try {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        opened = false;
      }
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          content: Text(failureMessage),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
