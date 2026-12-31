import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/settings_provider.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class FreediaApp extends StatelessWidget {
  const FreediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = SettingsStore.instance;

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          initialRoute: AppRoutes.splash,
          routes: AppRoutes.routes,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(settings.fontScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
