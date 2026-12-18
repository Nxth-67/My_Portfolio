import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load the saved theme before the first frame so visitors never see a
  // flash of the wrong colour scheme.
  final ThemeController themeController = ThemeController();
  await themeController.load();

  runApp(PortfolioApp(themeController: themeController));
}
