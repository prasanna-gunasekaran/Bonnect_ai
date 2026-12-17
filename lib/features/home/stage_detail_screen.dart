import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/business_stage.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/stage_l10n_helper.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class StageDetailScreen extends ConsumerStatefulWidget {
  const StageDetailScreen({super.key, required this.stageNumber});

  final int stageNumber;

  @override
  ConsumerState<StageDetailScreen> createState() => _StageDetailScreenState();
}

class _StageDetailScreenState extends ConsumerState<StageDetailScreen> {
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    final notes = ref.read(stagesProvider).notes[widget.stageNumber] ?? '';
    _notesController = TextEditingController(text: notes);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stages = ref.watch(businessStagesListProvider);
    final stage = stages.firstWhere(
      (s) => s.stageNumber == widget.stageNumber,
      orElse: () => stages.first,
    );
    final textTheme = Theme.of(context).textTheme;
    final title = StageL10nHelper.titleForStage(l10n, stage.stageNumber);
    final summary = StageL10nHelper.summaryForStage(l10n, stage.stageNumber);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l10n.stageLabel(stage.stageNumber))),
      body: SingleChildScrollView(
        child: ResponsivePageContainer(
          maxWidth: AppSpacing.narrowContentWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.lightTeal,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            StageL10nHelper.iconForStage(stage.stageNumber),
                            color: AppColors.darkTeal,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.stageLabel(stage.stageNumber),
                                style: textTheme.labelMedium?.copyWith(
                                  color: AppColors.darkTeal,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(title, style: textTheme.headlineMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(summary, style: textTheme.bodyLarge),
                    const SizedBox(height: AppSpacing.md),
                    Phase1NoticeBanner(message: l10n.basicGuidanceBadge),
                    const SizedBox(height: AppSpacing.lg),
                    const VoiceControlsRow(compact: true),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      StageL10nHelper.statusLabel(l10n, stage.status),
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.stageStatusNotStarted),
                          selected: stage.status == StageStatus.notStarted,
                          onSelected: (_) => ref
                              .read(stagesProvider.notifier)
                              .setStageStatus(
                                stage.stageNumber,
                                StageStatus.notStarted,
                              ),
                        ),
                        ChoiceChip(
                          label: Text(l10n.stageStatusInProgress),
                          selected: stage.status == StageStatus.inProgress,
                          onSelected: (_) => ref
                              .read(stagesProvider.notifier)
                              .setStageStatus(
                                stage.stageNumber,
                                StageStatus.inProgress,
                              ),
                        ),
                        ChoiceChip(
                          label: Text(l10n.stageStatusCompleted),
                          selected: stage.status == StageStatus.completed,
                          onSelected: (_) => ref
                              .read(stagesProvider.notifier)
                              .setStageStatus(
                                stage.stageNumber,
                                StageStatus.completed,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.stageNotesLabel, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    TextField(
                      controller: _notesController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: l10n.stageNotesHint,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: () async {
                          await ref
                              .read(stagesProvider.notifier)
                              .setStageNotes(
                                stage.stageNumber,
                                _notesController.text.trim(),
                              );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.saveProfileSuccess)),
                            );
                          }
                        },
                        icon: const Icon(Icons.save_outlined),
                        label: Text(l10n.saveBtn),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
