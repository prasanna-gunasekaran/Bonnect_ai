import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';
import '../../core/providers/app_providers.dart';
import '../../l10n/app_localizations.dart';

class BConnectApp extends ConsumerWidget {
  const BConnectApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesProvider);
    final router = ref.watch(appRouterProvider);
    final locale = Locale(prefs.languageCode);

    return MaterialApp.router(
      title: 'BConnect AI',
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.build(
        locale: locale,
        isGuidedMode: prefs.isGuidedMode,
        reduceMotion: prefs.reduceMotion,
      ),
      routerConfig: router,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final systemScale = media.textScaler.scale(1.0);
        final combinedScale = (systemScale * prefs.textScaleFactor).clamp(
          0.85,
          2.0,
        );
        return MediaQuery(
          data: media.copyWith(textScaler: TextScaler.linear(combinedScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
