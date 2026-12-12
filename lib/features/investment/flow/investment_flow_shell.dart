import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'investment_step.dart';

class InvestmentFlowShell extends StatelessWidget {
  const InvestmentFlowShell({
    required this.navigatorKey,
    required this.step,
    required this.child,
    super.key,
  });

  final GlobalKey<NavigatorState> navigatorKey;
  final InvestmentStep step;
  final Widget child;

  void _goBack(BuildContext context) {
    final navigator = navigatorKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
    } else {
      context.goNamed('home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progressLabel = l10n.stepProgress(
      step.number,
      InvestmentStep.values.length,
    );

    // This shell stays mounted as steps are pushed and popped inside its child.
    // Progress follows the top named route, not the shell's URI or a counter.
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => _goBack(context)),
        title: Text(l10n.createPortfolio),
        actions: [
          IconButton(
            onPressed: () => context.goNamed('home'),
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
                        value: step.progress,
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
