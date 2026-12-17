import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/business_strategy.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class StrategiesScreen extends ConsumerStatefulWidget {
  const StrategiesScreen({super.key});

  @override
  ConsumerState<StrategiesScreen> createState() => _StrategiesScreenState();
}

class _StrategiesScreenState extends ConsumerState<StrategiesScreen> {
  StrategyCategory? _selectedCategory;
  bool _savedOnly = false;

  String _categoryLabel(AppLocalizations l10n, StrategyCategory cat) {
    switch (cat) {
      case StrategyCategory.beforeLaunch:
        return l10n.stratBeforeLaunch;
      case StrategyCategory.launchBusiness:
        return l10n.stratLaunch;
      case StrategyCategory.findNewCustomers:
        return l10n.stratFindCustomers;
      case StrategyCategory.keepExistingCustomers:
        return l10n.stratKeepCustomers;
      case StrategyCategory.improveBusiness:
        return l10n.stratImprove;
      case StrategyCategory.expandBusiness:
        return l10n.stratExpand;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final strategies = ref.watch(strategiesProvider);
    final lang = prefs.languageCode;

    final filtered = strategies.where((s) {
      if (_savedOnly && !s.isSaved) return false;
      if (_selectedCategory != null && s.category != _selectedCategory) {
        return false;
      }
      return true;
    }).toList();

    final savedCount = strategies.where((s) => s.isSaved).length;

    return SingleChildScrollView(
      child: ResponsivePageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleHeroHeader(
              icon: Icons.trending_up_rounded,
              title: l10n.growTitle,
              subtitle: l10n.growSubtitle,
            ),
            const SizedBox(height: AppSpacing.md),
            Phase1NoticeBanner(message: l10n.growPhase1Notice),
            const SizedBox(height: AppSpacing.md),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: Text('${l10n.savedStrategies} ($savedCount)'),
                    selected: _savedOnly,
                    onSelected: (v) => setState(() => _savedOnly = v),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(l10n.allStrategies),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 8),
                  for (final cat in StrategyCategory.values) ...[
                    ChoiceChip(
                      label: Text(_categoryLabel(l10n, cat)),
                      selected: _selectedCategory == cat,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 900) {
                  return Column(
                    children: [
                      for (final strat in filtered) ...[
                        _StrategyCard(
                          strategy: strat,
                          languageCode: lang,
                          categoryLabel: _categoryLabel(l10n, strat.category),
                          onToggleSave: () => ref
                              .read(strategiesProvider.notifier)
                              .toggleSaved(strat.id),
                          onToggleComplete: () => ref
                              .read(strategiesProvider.notifier)
                              .toggleCompleted(strat.id),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                    ],
                  );
                }
                return Column(
                  children: [
                    for (int i = 0; i < filtered.length; i += 2) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _StrategyCard(
                              strategy: filtered[i],
                              languageCode: lang,
                              categoryLabel: _categoryLabel(
                                l10n,
                                filtered[i].category,
                              ),
                              onToggleSave: () => ref
                                  .read(strategiesProvider.notifier)
                                  .toggleSaved(filtered[i].id),
                              onToggleComplete: () => ref
                                  .read(strategiesProvider.notifier)
                                  .toggleCompleted(filtered[i].id),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: i + 1 < filtered.length
                                ? _StrategyCard(
                                    strategy: filtered[i + 1],
                                    languageCode: lang,
                                    categoryLabel: _categoryLabel(
                                      l10n,
                                      filtered[i + 1].category,
                                    ),
                                    onToggleSave: () => ref
                                        .read(strategiesProvider.notifier)
                                        .toggleSaved(filtered[i + 1].id),
                                    onToggleComplete: () => ref
                                        .read(strategiesProvider.notifier)
                                        .toggleCompleted(filtered[i + 1].id),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                      if (i + 2 < filtered.length)
                        const SizedBox(height: AppSpacing.md),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

class _StrategyCard extends StatelessWidget {
  const _StrategyCard({
    required this.strategy,
    required this.languageCode,
    required this.categoryLabel,
    required this.onToggleSave,
    required this.onToggleComplete,
  });

  final BusinessStrategy strategy;
  final String languageCode;
  final String categoryLabel;
  final VoidCallback onToggleSave;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final steps = strategy.steps(languageCode);

    return AppSectionCard(
      topAccentColor: strategy.isCompleted
          ? AppColors.success
          : AppColors.primaryTeal,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(
                label: Text(categoryLabel),
                backgroundColor: AppColors.lightTeal,
                labelStyle: textTheme.labelMedium?.copyWith(
                  color: AppColors.darkTeal,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (strategy.estimatedBudgetInr != null)
                Chip(
                  label: Text(
                    '${l10n.estBudgetLabel} ${CurrencyFormatter.formatInr(strategy.estimatedBudgetInr!)}',
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(strategy.title(languageCode), style: textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(strategy.summary(languageCode), style: textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.actionStepsLabel, style: textTheme.titleMedium),
          const SizedBox(height: 6),
          for (int i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}. ',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkTeal,
                    ),
                  ),
                  Expanded(child: Text(steps[i], style: textTheme.bodyMedium)),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: onToggleSave,
                icon: Icon(
                  strategy.isSaved
                      ? Icons.bookmark_added_rounded
                      : Icons.bookmark_add_outlined,
                ),
                label: Text(
                  strategy.isSaved ? l10n.savedStrategy : l10n.saveStrategy,
                ),
              ),
              strategy.isCompleted
                  ? FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.successDark,
                      ),
                      onPressed: onToggleComplete,
                      icon: const Icon(Icons.check_circle_rounded),
                      label: Text(l10n.stageStatusCompleted),
                    )
                  : OutlinedButton.icon(
                      onPressed: onToggleComplete,
                      icon: const Icon(Icons.check_outlined),
                      label: Text(l10n.markComplete),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
