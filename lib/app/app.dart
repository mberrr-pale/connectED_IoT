import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import '../core/localization/language_controller.dart';
import '../l10n/app_localizations.dart';
import 'routes.dart';

class ConnectedIoTApp extends StatelessWidget {
  const ConnectedIoTApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: LanguageController.instance,
      builder: (context, child) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: LanguageController.instance.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          initialRoute: AppConstants.splashRoute,
          routes: AppRoutes.routes,
        );
      },
    );
  }
}
