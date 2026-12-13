import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../app/routing/app_route.dart';

class InvestmentFlowShell extends StatelessWidget {
  const InvestmentFlowShell({
    required this.step,
    required this.child,
    super.key,
  });

  final AppRoute step;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Only the pages inside this shell count towards progress.
    final titles = {
      AppRoute.riskAssessment: l10n.riskAssessmentTitle,
      AppRoute.portfolioSelection: l10n.portfolioSelectionTitle,
      AppRoute.allocation: l10n.allocationTitle,
      AppRoute.review: l10n.reviewTitle,
    };
    final number = titles.keys.toList().indexOf(step) + 1;
    final progressLabel = l10n.stepProgress(number, titles.length);

    // This shell stays mounted as steps are pushed and popped inside its child.
    // Progress follows the top named route, not the shell's URI or a counter.
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: AnimatedSwitcher(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          // Fade out the old title before showing the new one.
          switchInCurve: const Interval(0.5, 1),
          switchOutCurve: const Interval(0.5, 1),
          // Give both titles the same width so shorter text stays in place.
          child: SizedBox(
            key: ValueKey(step),
            width: double.infinity,
            child: Text(titles[step]!),
          ),
        ),
        surfaceTintColor: Colors.transparent,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        actions: [
          IconButton(
            onPressed: () => context.goNamed(AppRoute.home.name),
            tooltip: l10n.cancel,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(progressLabel),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: number / titles.length,
                        semanticsLabel: progressLabel,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(child: ClipRect(child: child)),
          ],
        ),
      ),
    );
  }
}
