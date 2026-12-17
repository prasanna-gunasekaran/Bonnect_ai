import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/business_stage.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/stage_l10n_helper.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _aiController = TextEditingController();

  @override
  void dispose() {
    _aiController.dispose();
    super.dispose();
  }

  void _showAiPhase1Dialog(BuildContext context, String query) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(
              Icons.info_outline_rounded,
              color: AppColors.primaryTeal,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.aiPhase1NoticeTitle)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (query.trim().isNotEmpty) ...[
              Text(
                '"$query"',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: AppColors.darkTeal),
              ),
              const SizedBox(height: 12),
            ],
            Text(l10n.aiPhase1NoticeBody),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.closeBtn),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final profile = ref.watch(businessProfileProvider);
    final stages = ref.watch(businessStagesListProvider);
    final recommendedStageNum = ref.watch(recommendedStageProvider);
    final tasks = ref.watch(tasksProvider);
    final textTheme = Theme.of(context).textTheme;
    final isGuided = prefs.isGuidedMode;

    final greeting = profile.ownerName.trim().isNotEmpty
        ? l10n.homeGreeting(profile.ownerName.trim())
        : l10n.homeGreetingDefault;

    final businessTitle = profile.businessName.trim().isNotEmpty
        ? profile.businessName.trim()
        : (profile.businessIdea.trim().isNotEmpty
              ? profile.businessIdea.trim()
              : l10n.notSureYet);

    final completedTasksCount = tasks.where((t) => t.isCompleted).length;
    final upcomingTasksCount = tasks.where((t) => !t.isCompleted).length;

    final nextStageTitle = StageL10nHelper.titleForStage(
      l10n,
      recommendedStageNum,
    );
    final nextStageSummary = StageL10nHelper.summaryForStage(
      l10n,
      recommendedStageNum,
    );

    return SingleChildScrollView(
      child: ResponsivePageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // SECTION A & B: WELCOME HERO + NEXT RECOMMENDED STEP
            LayoutBuilder(
              builder: (context, constraints) {
                final welcomeCard = AppSectionCard(
                  backgroundColor: AppColors.darkTeal,
                  borderColor: AppColors.darkTeal,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              greeting,
                              style: textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: AppRadii.chipRadius,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.language_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  prefs.languageCode == 'ta'
                                      ? l10n.languageTamil
                                      : l10n.languageEnglish,
                                  style: textTheme.labelMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.storefront_outlined,
                                size: 20,
                                color: AppColors.lightTeal,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  businessTitle,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightTeal,
                              borderRadius: AppRadii.chipRadius,
                            ),
                            child: Text(
                              l10n.stageLabel(profile.currentStageNumber),
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.darkTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );

                final nextStepCard = AppSectionCard(
                  backgroundColor: AppColors.lightTeal,
                  borderColor: AppColors.primaryTeal.withValues(alpha: 0.45),
                  topAccentColor: AppColors.primaryTeal,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.assistant_direction_rounded,
                            color: AppColors.darkTeal,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.nextStepTitle,
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.darkTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.helpTooltip,
                            onPressed: () => context.push('/help'),
                            icon: const Icon(
                              Icons.help_outline_rounded,
                              color: AppColors.darkTeal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${recommendedStageNum.toString().padLeft(2, '0')}. $nextStageTitle',
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.darkTeal,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(nextStageSummary, style: textTheme.bodyLarge),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.basicGuidanceBadge,
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.darkTeal,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          FilledButton.icon(
                            onPressed: () =>
                                context.push('/stage/$recommendedStageNum'),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(l10n.startBtn),
                          ),
                          if (isGuided) const VoiceControlsRow(compact: true),
                        ],
                      ),
                    ],
                  ),
                );

                if (constraints.maxWidth >= 900) {
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 5, child: welcomeCard),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(flex: 6, child: nextStepCard),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    welcomeCard,
                    const SizedBox(height: AppSpacing.md),
                    nextStepCard,
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),

            // SECTION D: BUSINESS OVERVIEW (Shown compactly in Guided, detailed in Standard)
            Text(l10n.businessOverviewTitle, style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth >= 700 ? 4 : 2;
                final items = [
                  (
                    l10n.currentStageLabel,
                    '${profile.currentStageNumber}/10',
                    Icons.flag_outlined,
                    AppColors.primaryTeal,
                  ),
                  (
                    l10n.completedTasksLabel,
                    '$completedTasksCount',
                    Icons.check_circle_outline_rounded,
                    AppColors.success,
                  ),
                  (
                    l10n.upcomingTasksLabel,
                    '$upcomingTasksCount',
                    Icons.pending_actions_rounded,
                    AppColors.warning,
                  ),
                  (
                    l10n.budgetLabel,
                    profile.investmentBudgetInr != null
                        ? CurrencyFormatter.formatInr(
                            profile.investmentBudgetInr!,
                          )
                        : l10n.budgetNotSet,
                    Icons.account_balance_wallet_outlined,
                    AppColors.darkTeal,
                  ),
                ];

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 140,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, idx) {
                    final item = items[idx];
                    return AppSectionCard(
                      topAccentColor: item.$4,
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(item.$3, size: 22, color: item.$4),
                          Text(
                            item.$2,
                            style: textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryText,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            item.$1,
                            style: textTheme.labelMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            if (!isGuided) ...[
              const SizedBox(height: AppSpacing.sm),
              Phase1NoticeBanner(
                message:
                    '${l10n.importantReminders}: ${l10n.reminderLocalSave}',
              ),
            ],
            const SizedBox(height: AppSpacing.lg),

            // SECTION C: BUSINESS JOURNEY (10 STAGES)
            Text(l10n.businessJourneyTitle, style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoCols = constraints.maxWidth >= 760;
                if (!twoCols) {
                  return Column(
                    children: [
                      for (final stage in stages) ...[
                        _StageCard(stage: stage),
                        const SizedBox(height: 12),
                      ],
                    ],
                  );
                }
                return Column(
                  children: [
                    for (int i = 0; i < stages.length; i += 2) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _StageCard(stage: stages[i])),
                          const SizedBox(width: 12),
                          Expanded(
                            child: i + 1 < stages.length
                                ? _StageCard(stage: stages[i + 1])
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                      if (i + 2 < stages.length) const SizedBox(height: 12),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),

            // SECTION E: ASK BCONNECT AI
            AppSectionCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.auto_awesome_outlined,
                        color: AppColors.primaryTeal,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.askAiTitle,
                          style: textTheme.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.askAiSubtitle, style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _aiController,
                          decoration: InputDecoration(
                            hintText: l10n.askAiInputHint,
                          ),
                          onSubmitted: (val) =>
                              _showAiPhase1Dialog(context, val),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () =>
                            _showAiPhase1Dialog(context, _aiController.text),
                        child: const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const VoiceControlsRow(compact: true),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.suggestedQuestionsLabel,
                    style: textTheme.labelMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final q in [
                        l10n.sqNextStep,
                        l10n.sqMoneyNeeded,
                        l10n.sqCustomers,
                        l10n.sqSuppliers,
                      ])
                        ActionChip(
                          label: Text(q),
                          onPressed: () => _showAiPhase1Dialog(context, q),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({required this.stage});

  final BusinessStage stage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final title = StageL10nHelper.titleForStage(l10n, stage.stageNumber);
    final summary = StageL10nHelper.summaryForStage(l10n, stage.stageNumber);
    final statusText = StageL10nHelper.statusLabel(l10n, stage.status);

    Color badgeBg;
    Color badgeFg;
    IconData statusIcon;
    switch (stage.status) {
      case StageStatus.completed:
        badgeBg = AppColors.successLight;
        badgeFg = AppColors.successDark;
        statusIcon = Icons.check_circle_rounded;
      case StageStatus.inProgress:
        badgeBg = AppColors.warningLight;
        badgeFg = AppColors.warningDark;
        statusIcon = Icons.timelapse_rounded;
      case StageStatus.notStarted:
        badgeBg = AppColors.neutralLight;
        badgeFg = AppColors.secondaryText;
        statusIcon = Icons.radio_button_unchecked_rounded;
    }

    final actionLabel = stage.status == StageStatus.completed
        ? l10n.revisitBtn
        : (stage.status == StageStatus.inProgress
              ? l10n.continueBtn
              : l10n.startBtn);

    final phaseAccent = stage.stageNumber <= 4
        ? AppColors.primaryTeal
        : (stage.stageNumber <= 8 ? AppColors.warning : AppColors.success);

    return AppSectionCard(
      topAccentColor: phaseAccent,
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
                  color: AppColors.lightTeal,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  StageL10nHelper.iconForStage(stage.stageNumber),
                  color: AppColors.darkTeal,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${stage.stageNumber.toString().padLeft(2, '0')}. $title',
                  style: textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            summary,
            style: textTheme.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: AppRadii.chipRadius,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusIcon, size: 16, color: badgeFg),
                    const SizedBox(width: 6),
                    Text(
                      statusText,
                      style: textTheme.labelMedium?.copyWith(
                        color: badgeFg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: () => context.push('/stage/${stage.stageNumber}'),
                child: Text(actionLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
