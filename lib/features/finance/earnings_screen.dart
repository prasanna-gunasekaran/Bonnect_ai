import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/financial_models.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class EarningsScreen extends ConsumerStatefulWidget {
  const EarningsScreen({super.key});

  @override
  ConsumerState<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends ConsumerState<EarningsScreen> {
  TransactionType? _filterType;

  Future<void> _openTransactionForm(
    BuildContext context, {
    required TransactionType initialType,
    FinancialTransaction? existing,
  }) async {
    final l10n = AppLocalizations.of(context);
    final amountCtrl = TextEditingController(
      text: existing != null ? existing.amountInr.toStringAsFixed(0) : '',
    );
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    TransactionType type = existing?.type ?? initialType;
    DateTime date = existing?.date ?? DateTime.now();

    final incomeCategories = ['Sales', 'Services', 'Commission', 'Other'];
    final expenseCategories = [
      'Materials',
      'Rent',
      'Transport',
      'Utilities',
      'Packaging',
      'Other',
    ];
    String category =
        existing?.category ??
        (type == TransactionType.income
            ? incomeCategories.first
            : expenseCategories.first);

    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final cats = type == TransactionType.income
              ? incomeCategories
              : expenseCategories;
          if (!cats.contains(category)) category = cats.first;

          return AlertDialog(
            title: Text(
              existing != null
                  ? l10n.editTransactionTitle
                  : (type == TransactionType.income
                        ? l10n.addIncomeBtn
                        : l10n.addExpenseBtn),
            ),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SegmentedButton<TransactionType>(
                      segments: [
                        ButtonSegment(
                          value: TransactionType.income,
                          label: Text(l10n.filterIncome),
                        ),
                        ButtonSegment(
                          value: TransactionType.expense,
                          label: Text(l10n.filterExpense),
                        ),
                      ],
                      selected: {type},
                      onSelectionChanged: (sel) {
                        setDialogState(() {
                          type = sel.first;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: amountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.amountLabel,
                        prefixIcon: const Icon(Icons.currency_rupee_rounded),
                      ),
                      validator: (v) {
                        final parsed = double.tryParse(v?.trim() ?? '');
                        if (parsed == null || parsed <= 0) {
                          return l10n.amountError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: category,
                      decoration: InputDecoration(
                        labelText: l10n.categoryLabel,
                      ),
                      items: [
                        for (final c in cats)
                          DropdownMenuItem(value: c, child: Text(c)),
                      ],
                      onChanged: (v) {
                        if (v != null) setDialogState(() => category = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: descCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.descriptionLabel,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: date,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2035),
                        );
                        if (picked != null) {
                          setDialogState(() => date = picked);
                        }
                      },
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(
                        '${l10n.dateLabel}: ${DateFormat.yMMMd().format(date)}',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(l10n.cancelBtn),
              ),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  final amount = double.parse(amountCtrl.text.trim());
                  final notifier = ref.read(transactionsProvider.notifier);
                  if (existing == null) {
                    await notifier.addTransaction(
                      amountInr: amount,
                      category: category,
                      description: descCtrl.text.trim(),
                      date: date,
                      type: type,
                    );
                  } else {
                    await notifier.updateTransaction(
                      existing.copyWith(
                        amountInr: amount,
                        category: category,
                        description: descCtrl.text.trim(),
                        date: date,
                        type: type,
                      ),
                    );
                  }
                  if (ctx.mounted) Navigator.of(ctx).pop();
                },
                child: Text(l10n.saveBtn),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final transactions = ref.watch(transactionsProvider);
    final summary = ref.watch(financialSummaryProvider);
    final textTheme = Theme.of(context).textTheme;
    final isGuided = prefs.isGuidedMode;

    final filteredTx = _filterType == null
        ? transactions
        : transactions.where((t) => t.type == _filterType).toList();

    return SingleChildScrollView(
      child: ResponsivePageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.earningsTitle, style: textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(l10n.earningsSubtitle, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),

            // Add Income / Add Expense prominent action buttons
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.successDark,
                  ),
                  onPressed: () => _openTransactionForm(
                    context,
                    initialType: TransactionType.income,
                  ),
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: Text(l10n.addIncomeBtn),
                ),
                OutlinedButton.icon(
                  onPressed: () => _openTransactionForm(
                    context,
                    initialType: TransactionType.expense,
                  ),
                  icon: const Icon(Icons.remove_circle_outline_rounded),
                  label: Text(l10n.addExpenseBtn),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // Summary Cards (Guided & Standard)
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 760;
                final cards = [
                  _SummaryCard(
                    title: l10n.moneyEarned,
                    subtitle: l10n.moneyEarnedDesc,
                    amount: CurrencyFormatter.formatInr(summary.totalIncomeInr),
                    icon: Icons.arrow_downward_rounded,
                    accentBg: AppColors.successLight,
                    accentFg: AppColors.successDark,
                  ),
                  _SummaryCard(
                    title: l10n.moneySpent,
                    subtitle: l10n.moneySpentDesc,
                    amount: CurrencyFormatter.formatInr(
                      summary.totalExpenseInr,
                    ),
                    icon: Icons.arrow_upward_rounded,
                    accentBg: AppColors.errorLight,
                    accentFg: AppColors.errorDark,
                  ),
                  _SummaryCard(
                    title: l10n.moneyRemaining,
                    subtitle: l10n.moneyRemainingDesc,
                    amount: CurrencyFormatter.formatInr(summary.cashSurplusInr),
                    icon: Icons.account_balance_wallet_outlined,
                    accentBg: AppColors.lightTeal,
                    accentFg: AppColors.darkTeal,
                  ),
                ];

                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < cards.length; i++) ...[
                        Expanded(child: cards[i]),
                        if (i < cards.length - 1) const SizedBox(width: 12),
                      ],
                    ],
                  );
                }
                return Column(
                  children: [
                    for (final c in cards) ...[c, const SizedBox(height: 12)],
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Phase1NoticeBanner(message: l10n.cashSurplusNote),
            const SizedBox(height: AppSpacing.lg),

            if (summary.isEmpty)
              EmptyStateView(
                icon: Icons.account_balance_wallet_outlined,
                title: l10n.earningsEmptyTitle,
                body: l10n.earningsEmptyBody,
              )
            else ...[
              // Standard Mode Chart & Monthly Breakdown
              if (!isGuided && summary.monthlyBreakdowns.isNotEmpty) ...[
                Text(l10n.monthlyBreakdownTitle, style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                AppSectionCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: SizedBox(
                    height: 220,
                    child: _MonthlyChart(
                      breakdowns: summary.monthlyBreakdowns.take(6).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],

              // Transaction History
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.transactionHistoryTitle,
                      style: textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: Text(l10n.filterAll),
                    selected: _filterType == null,
                    onSelected: (_) => setState(() => _filterType = null),
                  ),
                  ChoiceChip(
                    label: Text(l10n.filterIncome),
                    selected: _filterType == TransactionType.income,
                    onSelected: (_) =>
                        setState(() => _filterType = TransactionType.income),
                  ),
                  ChoiceChip(
                    label: Text(l10n.filterExpense),
                    selected: _filterType == TransactionType.expense,
                    onSelected: (_) =>
                        setState(() => _filterType = TransactionType.expense),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              for (final tx in filteredTx) ...[
                _TransactionTile(
                  tx: tx,
                  onEdit: () => _openTransactionForm(
                    context,
                    initialType: tx.type,
                    existing: tx,
                  ),
                  onDelete: () async {
                    final confirmed = await showConfirmDeleteDialog(
                      context: context,
                      title: l10n.deleteTransactionTitle,
                      body: l10n.deleteTransactionBody,
                      confirmLabel: l10n.deleteBtn,
                    );
                    if (confirmed) {
                      await ref
                          .read(transactionsProvider.notifier)
                          .deleteTransaction(tx.id);
                    }
                  },
                ),
                const SizedBox(height: 10),
              ],
            ],
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    required this.accentBg,
    required this.accentFg,
  });

  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final Color accentBg;
  final Color accentFg;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppSectionCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: accentBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accentFg),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: textTheme.titleMedium)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: textTheme.headlineMedium?.copyWith(color: accentFg),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.tx,
    required this.onEdit,
    required this.onDelete,
  });

  final FinancialTransaction tx;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isIncome = tx.type == TransactionType.income;
    final fg = isIncome ? AppColors.successDark : AppColors.errorDark;
    final bg = isIncome ? AppColors.successLight : AppColors.errorLight;

    return AppSectionCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isIncome
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              color: fg,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.category,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (tx.description.isNotEmpty)
                  Text(
                    tx.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                Text(
                  DateFormat.yMMMd().format(tx.date),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isIncome ? '+' : '-'} ${CurrencyFormatter.formatInr(tx.amountInr)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: l10n.editBtn,
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 20),
                  ),
                  IconButton(
                    tooltip: l10n.deleteBtn,
                    onPressed: onDelete,
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MonthlyChart extends StatelessWidget {
  const _MonthlyChart({required this.breakdowns});

  final List<MonthlyBreakdown> breakdowns;

  @override
  Widget build(BuildContext context) {
    final reversed = breakdowns.reversed.toList();
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= reversed.length) {
                  return const SizedBox.shrink();
                }
                final m = reversed[idx];
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '${m.month}/${m.year % 100}',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: [
          for (int i = 0; i < reversed.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: reversed[i].incomeInr,
                  color: AppColors.success,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
                BarChartRodData(
                  toY: reversed[i].expenseInr,
                  color: AppColors.error,
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
