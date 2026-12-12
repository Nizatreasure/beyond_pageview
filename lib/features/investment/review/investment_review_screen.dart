import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../flow/cubit/investment_journey_cubit.dart';
import '../flow/investment_labels.dart';
import 'cubit/investment_review_cubit.dart';

class InvestmentReviewScreen extends StatelessWidget {
  const InvestmentReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final journey = context.read<InvestmentJourneyCubit>().state;
    final configuration = journey.configuration!;
    final mix = configuration.mix;
    final amounts = configuration.breakdown;
    final review = context.watch<InvestmentReviewCubit>();
    final text = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(l10n.reviewTitle, style: text.titleLarge),
              const SizedBox(height: 24),
              Text(l10n.riskAssessmentTitle, style: text.titleMedium),
              Text(journey.assessment!.profile.title(l10n)),
              const Divider(height: 32),
              Text(l10n.reviewPortfolio, style: text.titleMedium),
              Text(journey.portfolio!.id.title(l10n)),
              const Divider(height: 32),
              Text(l10n.reviewAmount, style: text.titleMedium),
              Text(formatPence(configuration.amountPence)),
              const SizedBox(height: 16),
              for (final (label, percent, pence) in [
                (l10n.sharesLabel, mix.shares, amounts.shares),
                (l10n.bondsLabel, mix.bonds, amounts.bonds),
                (l10n.cashLabel, mix.cash, amounts.cash),
              ])
                Text(l10n.reviewSplit(label, percent, formatPence(pence))),
              const Divider(height: 32),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: review.state.confirmed,
                onChanged: (value) => review.confirm(value ?? false),
                title: Text(l10n.reviewDeclaration),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
