import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.homeHeading,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text(l10n.homeIntroduction),
                const SizedBox(height: 24),
                Text(l10n.simulationDisclaimer),
                const SizedBox(height: 24),
                // Enabled when the investment shell and its routes are added.
                FilledButton(
                  onPressed: null,
                  child: Text(l10n.startInvestmentJourney),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
