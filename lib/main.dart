import 'package:material_ui/material_ui.dart';
import 'core/di/injection_container.dart';
import 'presentation/pages/main_shell_page.dart';
import 'presentation/theme/app_theme.dart';

import 'package:flutter_native_splash/flutter_native_splash.dart';


void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  final dependencies = AppDependencies.create();
  FlutterNativeSplash.remove(); // Retire le splash screen une fois prêt
  runApp(NutriSuiviApp(dependencies: dependencies));
}

class NutriSuiviApp extends StatefulWidget {
  final AppDependencies dependencies;

  const NutriSuiviApp({super.key, required this.dependencies});

  @override
  State<NutriSuiviApp> createState() => _NutriSuiviAppState();
}

class _NutriSuiviAppState extends State<NutriSuiviApp> {
  @override
  void dispose() {
    widget.dependencies.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriSuivi',
      debugShowCheckedModeBanner: false,
      theme: buildNutriTheme(),
      home: MainShellPage(deps: widget.dependencies),
    );
  }
}
