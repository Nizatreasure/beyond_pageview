import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/routing/app_route.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../flow/continue_button.dart';
import '../flow/cubit/investment_journey_cubit.dart';
import '../flow/investment_labels.dart';
import '../flow/investment_step_layout.dart';
import '../flow/models/risk_answers.dart';
import 'cubit/risk_assessment_cubit.dart';

class RiskAssessmentScreen extends StatelessWidget {
  const RiskAssessmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.watch<RiskAssessmentCubit>();
    final state = cubit.state;
    final assessment = state.assessment;
    final profileName = assessment?.profile.title(l10n);

    return InvestmentStepLayout(
      bottomButton: ContinueButton(
        nextStep: AppRoute.portfolioSelection,
        onSave: assessment == null
            ? null
            : () => context.read<InvestmentJourneyCubit>().commitAssessment(
                assessment,
              ),
      ),
      children: [
        Text(l10n.riskAssessmentDescription),
        const SizedBox(height: 24),
        _RiskQuestion<TimeHorizon>(
          question: l10n.timeHorizonQuestion,
          value: state.timeHorizon,
          onChanged: cubit.selectTimeHorizon,
          choices: [
            (TimeHorizon.underThreeYears, l10n.underThreeYears),
            (TimeHorizon.threeToFiveYears, l10n.threeToFiveYears),
            (TimeHorizon.overFiveYears, l10n.overFiveYears),
          ],
        ),
        if (state.requiresFundsAnswer) ...[
          const SizedBox(height: 16),
          _RiskQuestion<bool>(
            question: l10n.fundsAccessQuestion,
            value: state.needsAccessToFunds,
            onChanged: cubit.selectFundsAccess,
            choices: [(true, l10n.yesLabel), (false, l10n.noLabel)],
          ),
        ],
        const Divider(height: 32),
        _RiskQuestion<FluctuationComfort>(
          question: l10n.fluctuationQuestion,
          value: state.fluctuationComfort,
          onChanged: cubit.selectFluctuationComfort,
          choices: [
            (FluctuationComfort.smallChanges, l10n.smallChanges),
            (FluctuationComfort.someChanges, l10n.someChanges),
            (FluctuationComfort.largeChanges, l10n.largeChanges),
          ],
        ),
        const Divider(height: 32),
        _RiskQuestion<FallReaction>(
          question: l10n.fallReactionQuestion,
          value: state.fallReaction,
          onChanged: cubit.selectFallReaction,
          choices: [
            (FallReaction.sell, l10n.sellInvestments),
            (FallReaction.wait, l10n.waitBeforeDeciding),
            (FallReaction.investMore, l10n.investMore),
          ],
        ),
        const Divider(height: 32),
        Semantics(
          liveRegion: true,
          child: Text(
            profileName == null
                ? l10n.answerAllQuestions
                : l10n.exampleProfile(profileName),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 16),
        Text(l10n.simulationDisclaimer),
      ],
    );
  }
}

class _RiskQuestion<T> extends StatelessWidget {
  const _RiskQuestion({
    required this.question,
    required this.value,
    required this.onChanged,
    required this.choices,
  });

  final String question;
  final T? value;
  final ValueChanged<T> onChanged;
  final List<(T, String)> choices;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<T>(
      groupValue: value,
      onChanged: (answer) {
        if (answer != null) onChanged(answer);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              question,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: 8),
          for (final (answer, label) in choices)
            RadioListTile<T>(
              value: answer,
              title: Text(label),
              contentPadding: EdgeInsets.zero,
            ),
        ],
      ),
    );
  }
}
