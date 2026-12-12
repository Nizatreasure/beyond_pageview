import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../flow/models/portfolio.dart';
import 'cubit/portfolio_selection_cubit.dart';
import 'cubit/portfolio_selection_state.dart';

class PortfolioSelectionScreen extends StatelessWidget {
  const PortfolioSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<PortfolioSelectionCubit>();

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.portfolioSelectionTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(l10n.portfolioSelectionDescription),
                const SizedBox(height: 24),
                BlocBuilder<PortfolioSelectionCubit, PortfolioSelectionState>(
                  builder: (context, state) {
                    if (state.status == PortfolioLoadStatus.loading) {
                      return Column(
                        children: [
                          CircularProgressIndicator(
                            semanticsLabel: l10n.loadingPortfolios,
                          ),
                          const SizedBox(height: 16),
                          Text(l10n.loadingPortfolios),
                        ],
                      );
                    }
                    if (state.status == PortfolioLoadStatus.failure) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.portfolioLoadFailed),
                          const SizedBox(height: 8),
                          OutlinedButton(
                            onPressed: cubit.load,
                            child: Text(l10n.retry),
                          ),
                        ],
                      );
                    }
                    if (state.portfolios.isEmpty) {
                      return Text(l10n.noPortfolios);
                    }
                    return RadioGroup<PortfolioId>(
                      groupValue: state.selectedId,
                      onChanged: (id) {
                        if (id != null) cubit.select(id);
                      },
                      child: Column(
                        children: [
                          for (final portfolio in state.portfolios) ...[
                            RadioListTile<PortfolioId>(
                              value: portfolio.id,
                              title: Text(portfolio.id.title(l10n)),
                              subtitle: Text(
                                '${portfolio.id.description(l10n)}\n'
                                '${l10n.sampleAssetMix(portfolio.sampleMix.shares, portfolio.sampleMix.bonds, portfolio.sampleMix.cash)}',
                              ),
                              contentPadding: EdgeInsets.zero,
                            ),
                            const Divider(),
                          ],
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(l10n.simulationDisclaimer),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on PortfolioId {
  String title(AppLocalizations l10n) => switch (this) {
    PortfolioId.steady => l10n.steadyPortfolio,
    PortfolioId.steadyPlus => l10n.steadyPlusPortfolio,
    PortfolioId.balancedGrowth => l10n.balancedGrowthPortfolio,
    PortfolioId.growth => l10n.growthPortfolio,
  };

  String description(AppLocalizations l10n) => switch (this) {
    PortfolioId.steady => l10n.steadyDescription,
    PortfolioId.steadyPlus => l10n.steadyPlusDescription,
    PortfolioId.balancedGrowth => l10n.balancedGrowthDescription,
    PortfolioId.growth => l10n.growthDescription,
  };
}
