import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/business_stage.dart';
import '../../core/models/business_task.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/stage_l10n_helper.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  bool _showCompleted = false;

  Future<void> _openTaskForm(
    BuildContext context, [
    BusinessTask? existing,
  ]) async {
    final l10n = AppLocalizations.of(context);
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    TaskPriority priority = existing?.priority ?? TaskPriority.medium;
    DateTime? dueDate = existing?.dueDate;
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            existing == null ? l10n.newTaskTitle : l10n.editTaskTitle,
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    decoration: InputDecoration(labelText: l10n.taskTitleLabel),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.taskTitleLabel
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(labelText: l10n.taskDescLabel),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.taskPriorityLabel,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text(l10n.priorityLow),
                        selected: priority == TaskPriority.low,
                        onSelected: (_) =>
                            setDialogState(() => priority = TaskPriority.low),
                      ),
                      ChoiceChip(
                        label: Text(l10n.priorityMedium),
                        selected: priority == TaskPriority.medium,
                        onSelected: (_) => setDialogState(
                          () => priority = TaskPriority.medium,
                        ),
                      ),
                      ChoiceChip(
                        label: Text(l10n.priorityHigh),
                        selected: priority == TaskPriority.high,
                        onSelected: (_) =>
                            setDialogState(() => priority = TaskPriority.high),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: ctx,
                              initialDate: dueDate ?? DateTime.now(),
                              firstDate: DateTime(2024),
                              lastDate: DateTime(2035),
                            );
                            if (picked != null) {
                              setDialogState(() => dueDate = picked);
                            }
                          },
                          icon: const Icon(Icons.calendar_today_outlined),
                          label: Text(
                            dueDate == null
                                ? l10n.pickDate
                                : DateFormat.yMMMd().format(dueDate!),
                          ),
                        ),
                      ),
                      if (dueDate != null)
                        IconButton(
                          tooltip: l10n.clearDate,
                          onPressed: () => setDialogState(() => dueDate = null),
                          icon: const Icon(Icons.close_rounded),
                        ),
                    ],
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
                final notifier = ref.read(tasksProvider.notifier);
                if (existing == null) {
                  await notifier.addTask(
                    title: titleCtrl.text.trim(),
                    description: descCtrl.text.trim(),
                    priority: priority,
                    dueDate: dueDate,
                  );
                } else {
                  await notifier.updateTask(
                    existing.copyWith(
                      title: titleCtrl.text.trim(),
                      description: descCtrl.text.trim(),
                      priority: priority,
                      dueDate: dueDate,
                      clearDueDate: dueDate == null,
                    ),
                  );
                }
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: Text(l10n.saveBtn),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(businessProfileProvider);
    final tasks = ref.watch(tasksProvider);
    final stages = ref.watch(businessStagesListProvider);
    final textTheme = Theme.of(context).textTheme;

    final completedCount = tasks.where((t) => t.isCompleted).length;
    final totalCount = tasks.length;
    final double? progressRatio = totalCount == 0
        ? null
        : completedCount / totalCount;

    final visibleTasks = tasks
        .where((t) => _showCompleted ? t.isCompleted : !t.isCompleted)
        .toList();

    final completedStages = stages
        .where((s) => s.status == StageStatus.completed)
        .toList();

    return SingleChildScrollView(
      child: ResponsivePageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.progressTitle, style: textTheme.headlineMedium),
                      const SizedBox(height: 4),
                      Text(l10n.progressSubtitle, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => _openTaskForm(context),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.addTaskBtn),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Current stage & actual progress card
            AppSectionCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${l10n.currentStageLabel}: ${StageL10nHelper.titleForStage(l10n, profile.currentStageNumber)}',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.darkTeal,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (progressRatio != null) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.overallProgressLabel,
                          style: textTheme.bodyLarge,
                        ),
                        Text(
                          '$completedCount / $totalCount (${(progressRatio * 100).round()}%)',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.darkTeal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progressRatio,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(6),
                      backgroundColor: AppColors.lightTeal,
                      color: AppColors.primaryTeal,
                    ),
                  ] else
                    Text(l10n.progressEmptyBody, style: textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Filter tabs
            Wrap(
              spacing: 10,
              children: [
                ChoiceChip(
                  label: Text(
                    '${l10n.activeTasksTab} (${totalCount - completedCount})',
                  ),
                  selected: !_showCompleted,
                  onSelected: (_) => setState(() => _showCompleted = false),
                ),
                ChoiceChip(
                  label: Text('${l10n.completedTasksTab} ($completedCount)'),
                  selected: _showCompleted,
                  onSelected: (_) => setState(() => _showCompleted = true),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            if (tasks.isEmpty)
              EmptyStateView(
                icon: Icons.checklist_rounded,
                title: l10n.progressEmptyTitle,
                body: l10n.progressEmptyBody,
                action: FilledButton.icon(
                  onPressed: () => _openTaskForm(context),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.addTaskBtn),
                ),
              )
            else if (visibleTasks.isEmpty)
              EmptyStateView(
                icon: Icons.task_alt_rounded,
                title: _showCompleted
                    ? l10n.completedTasksTab
                    : l10n.activeTasksTab,
                body: l10n.progressEmptyBody,
              )
            else
              for (final task in visibleTasks) ...[
                _TaskCard(
                  task: task,
                  onToggle: () =>
                      ref.read(tasksProvider.notifier).toggleComplete(task.id),
                  onEdit: () => _openTaskForm(context, task),
                  onDelete: () async {
                    final confirmed = await showConfirmDeleteDialog(
                      context: context,
                      title: l10n.deleteTaskConfirmTitle,
                      body: l10n.deleteTaskConfirmBody,
                      confirmLabel: l10n.deleteBtn,
                    );
                    if (confirmed) {
                      await ref
                          .read(tasksProvider.notifier)
                          .deleteTask(task.id);
                    }
                  },
                ),
                const SizedBox(height: 12),
              ],

            const SizedBox(height: AppSpacing.lg),
            Text(l10n.milestonesTitle, style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            AppSectionCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: completedStages.isEmpty
                  ? Text(l10n.progressEmptyBody, style: textTheme.bodyMedium)
                  : Column(
                      children: [
                        for (final s in completedStages)
                          ListTile(
                            leading: const Icon(
                              Icons.emoji_events_outlined,
                              color: AppColors.successDark,
                            ),
                            title: Text(
                              StageL10nHelper.titleForStage(
                                l10n,
                                s.stageNumber,
                              ),
                            ),
                            subtitle: Text(l10n.stageStatusCompleted),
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

class _TaskCard extends StatelessWidget {
  const _TaskCard({
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final BusinessTask task;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    String priorityLabel;
    Color priorityBg;
    Color priorityFg;
    switch (task.priority) {
      case TaskPriority.high:
        priorityLabel = l10n.priorityHigh;
        priorityBg = AppColors.errorLight;
        priorityFg = AppColors.errorDark;
      case TaskPriority.medium:
        priorityLabel = l10n.priorityMedium;
        priorityBg = AppColors.warningLight;
        priorityFg = AppColors.warningDark;
      case TaskPriority.low:
        priorityLabel = l10n.priorityLow;
        priorityBg = AppColors.neutralLight;
        priorityFg = AppColors.secondaryText;
    }

    return AppSectionCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: priorityBg,
                  borderRadius: AppRadii.chipRadius,
                ),
                child: Text(
                  priorityLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: priorityFg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (task.dueDate != null)
                Text(
                  DateFormat.yMMMd().format(task.dueDate!),
                  style: textTheme.labelMedium,
                ),
              const Spacer(),
              IconButton(
                tooltip: l10n.editBtn,
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: l10n.deleteBtn,
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            task.title,
            style: textTheme.titleMedium?.copyWith(
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          if (task.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(task.description, style: textTheme.bodyMedium),
          ],
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: task.isCompleted
                ? OutlinedButton.icon(
                    onPressed: onToggle,
                    icon: const Icon(Icons.undo_rounded),
                    label: Text(l10n.markIncomplete),
                  )
                : FilledButton.icon(
                    onPressed: onToggle,
                    icon: const Icon(Icons.check_rounded),
                    label: Text(l10n.markComplete),
                  ),
          ),
        ],
      ),
    );
  }
}
