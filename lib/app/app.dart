import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import 'app_theme.dart';
import 'routing/app_router.dart';

class BeyondPageViewApp extends StatefulWidget {
  const BeyondPageViewApp({super.key});

  @override
  State<BeyondPageViewApp> createState() => _BeyondPageViewAppState();
}

class _BeyondPageViewAppState extends State<BeyondPageViewApp> {
  // Keep navigation history across rebuilds; the app owns the router's lifetime.
  late final _router = createAppRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('en', 'GB')],
      theme: buildAppTheme(),
      routerConfig: _router,
      builder: (context, child) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        excludeFromSemantics: true,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: child,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
