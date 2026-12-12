import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../flow/cubit/investment_journey_cubit.dart';
import '../flow/investment_step.dart';
import '../flow/models/risk_answers.dart';
import '../flow/models/risk_profile.dart';
import 'cubit/risk_assessment_cubit.dart';
import 'cubit/risk_assessment_state.dart';

class RiskAssessmentScreen extends StatefulWidget {
  const RiskAssessmentScreen({super.key});

  @override
  State<RiskAssessmentScreen> createState() => _RiskAssessmentScreenState();
}

class _RiskAssessmentScreenState extends State<RiskAssessmentScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RiskAssessmentCubit>();

    return BlocBuilder<RiskAssessmentCubit, RiskAssessmentState>(
      builder: (context, state) {
        final profileName = switch (state.profile) {
          RiskProfile.cautious => l10n.cautiousProfile,
          RiskProfile.balanced => l10n.balancedProfile,
          RiskProfile.adventurous => l10n.adventurousProfile,
          null => null,
        };

        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.riskAssessmentTitle,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(l10n.riskAssessmentDescription),
                        const SizedBox(height: 24),
                        _RiskQuestion<TimeHorizon>(
                          question: l10n.timeHorizonQuestion,
                          value: state.timeHorizon,
                          onChanged: cubit.selectTimeHorizon,
                          choices: [
                            (TimeHorizon.underThreeYears, l10n.underThreeYears),
                            (
                              TimeHorizon.threeToFiveYears,
                              l10n.threeToFiveYears,
                            ),
                            (TimeHorizon.overFiveYears, l10n.overFiveYears),
                          ],
                        ),
                        if (state.requiresFundsAnswer) ...[
                          const SizedBox(height: 16),
                          _RiskQuestion<bool>(
                            question: l10n.fundsAccessQuestion,
                            value: state.needsAccessToFunds,
                            onChanged: cubit.selectFundsAccess,
                            choices: [
                              (true, l10n.yesLabel),
                              (false, l10n.noLabel),
                            ],
                          ),
                        ],
                        const Divider(height: 32),
                        _RiskQuestion<FluctuationComfort>(
                          question: l10n.fluctuationQuestion,
                          value: state.fluctuationComfort,
                          onChanged: cubit.selectFluctuationComfort,
                          choices: [
                            (
                              FluctuationComfort.smallChanges,
                              l10n.smallChanges,
                            ),
                            (FluctuationComfort.someChanges, l10n.someChanges),
                            (
                              FluctuationComfort.largeChanges,
                              l10n.largeChanges,
                            ),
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
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  minimum: const EdgeInsets.all(16),
                  child: FilledButton(
                    onPressed: state.isComplete
                        ? () => _continue(context)
                        : null,
                    child: Text(l10n.continueLabel),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _continue(BuildContext context) {
    final assessment = context.read<RiskAssessmentCubit>().state.assessment;
    if (assessment == null) return;

    context.read<InvestmentJourneyCubit>().commitAssessment(assessment);

    context.pushNamed(InvestmentStep.portfolioSelection.name);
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
