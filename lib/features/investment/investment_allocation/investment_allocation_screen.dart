import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../flow/cubit/investment_journey_cubit.dart';
import '../flow/investment_labels.dart';
import '../flow/investment_step.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'cubit/investment_allocation_cubit.dart';
import 'cubit/investment_allocation_state.dart';

class InvestmentAllocationScreen extends StatelessWidget {
  const InvestmentAllocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<InvestmentAllocationCubit>();
    final state = context.watch<InvestmentAllocationCubit>().state;
    final configuration = state.configuration;
    final result = configuration?.breakdown;
    final total = state.total;
    final theme = Theme.of(context);

    Widget percentageField(
      String label,
      String value,
      ValueChanged<String> onChanged,
    ) {
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: TextFormField(
          initialValue: value,
          keyboardType: TextInputType.number,
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            suffixText: '%',
            errorMaxLines: 4,
            errorText: InvestmentAllocationState.percentage(value) == null
                ? l10n.percentageError
                : null,
          ),
        ),
      );
    }

    return BlocListener<InvestmentAllocationCubit, InvestmentAllocationState>(
      listener: (context, draft) {
        context.read<InvestmentJourneyCubit>().saveAllocationDraft(draft);
      },
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SafeArea(
            top: false,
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
                          l10n.allocationTitle,
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: state.amount,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (value) => cubit.update(amount: value),
                          decoration: InputDecoration(
                            labelText: l10n.amountLabel,
                            helperText: l10n.amountHint,
                            helperMaxLines: 6,
                            errorMaxLines: 6,
                            errorText:
                                state.amount.isNotEmpty &&
                                    state.amountPence == null
                                ? l10n.amountHint
                                : null,
                          ),
                        ),
                        percentageField(
                          l10n.sharesLabel,
                          state.shares,
                          (v) => cubit.update(shares: v),
                        ),
                        percentageField(
                          l10n.bondsLabel,
                          state.bonds,
                          (v) => cubit.update(bonds: v),
                        ),
                        percentageField(
                          l10n.cashLabel,
                          state.cash,
                          (v) => cubit.update(cash: v),
                        ),
                        const SizedBox(height: 16),
                        if (total != null) ...[
                          Text(
                            l10n.allocationTotal(total),
                            style: theme.textTheme.titleMedium,
                          ),
                          if (total != 100)
                            Text(
                              l10n.totalError,
                              style: TextStyle(color: theme.colorScheme.error),
                            ),
                        ],
                        if (result != null) ...[
                          const Divider(height: 32),
                          for (final (label, pence) in [
                            (l10n.sharesLabel, result.shares),
                            (l10n.bondsLabel, result.bonds),
                            (l10n.cashLabel, result.cash),
                          ])
                            Text(
                              l10n.allocationResult(label, formatPence(pence)),
                            ),
                        ],
                        const SizedBox(height: 24),
                        Text(l10n.simulationDisclaimer),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton(
                    onPressed: configuration == null
                        ? null
                        : () {
                            final journey = context
                                .read<InvestmentJourneyCubit>();
                            if (!journey.commitAllocation(configuration)) {
                              return;
                            }
                            FocusScope.of(context).unfocus();
                            context.pushNamed(InvestmentStep.review.name);
                          },
                    child: Text(l10n.continueLabel),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
