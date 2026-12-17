import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/user_profile.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SingleChildScrollView(
        child: ResponsivePageContainer(
          maxWidth: AppSpacing.narrowContentWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Language & Mode
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.chooseLanguage, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: 10,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.languageEnglish),
                          selected: prefs.languageCode == 'en',
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setLanguage('en'),
                        ),
                        ChoiceChip(
                          label: Text(l10n.languageTamil),
                          selected: prefs.languageCode == 'ta',
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setLanguage('ta'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(l10n.interfaceModeLabel, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.guidedModeTitle),
                          selected: prefs.isGuidedMode,
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setAssistanceMode(AssistanceMode.guided),
                        ),
                        ChoiceChip(
                          label: Text(l10n.standardModeTitle),
                          selected: !prefs.isGuidedMode,
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setAssistanceMode(AssistanceMode.standard),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Accessibility
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.accessibilitySection,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(l10n.textSizeLabel, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.textSizeNormal),
                          selected: prefs.textScaleFactor == 1.0,
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setTextScaleFactor(1.0),
                        ),
                        ChoiceChip(
                          label: Text(l10n.textSizeLarge),
                          selected: prefs.textScaleFactor == 1.15,
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setTextScaleFactor(1.15),
                        ),
                        ChoiceChip(
                          label: Text(l10n.textSizeExtraLarge),
                          selected: prefs.textScaleFactor == 1.3,
                          onSelected: (_) => ref
                              .read(preferencesProvider.notifier)
                              .setTextScaleFactor(1.3),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.reduceMotionLabel),
                      subtitle: Text(l10n.reduceMotionDesc),
                      value: prefs.reduceMotion,
                      onChanged: (v) => ref
                          .read(preferencesProvider.notifier)
                          .setReduceMotion(v),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Navigation shortcuts
              AppSectionCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.badge_outlined),
                      title: Text(l10n.profileTitle),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/profile'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.help_outline_rounded),
                      title: Text(l10n.helpTitle),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/help'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Data & Privacy
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.dataPrivacySection, style: textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.sm),
                    Phase1NoticeBanner(
                      message: l10n.localStorageNotice,
                      icon: Icons.privacy_tip_outlined,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.errorDark,
                        side: const BorderSide(color: AppColors.error),
                      ),
                      onPressed: () async {
                        final confirmed = await showConfirmDeleteDialog(
                          context: context,
                          title: l10n.resetDataConfirmTitle,
                          body: l10n.resetDataConfirmBody,
                          confirmLabel: l10n.resetDataBtn,
                        );
                        if (!confirmed) return;

                        await ref.read(storageRepositoryProvider).clearAll();
                        await ref
                            .read(preferencesProvider.notifier)
                            .resetToDefault();
                        await ref
                            .read(businessProfileProvider.notifier)
                            .reset();
                        await ref.read(stagesProvider.notifier).reset();
                        await ref.read(tasksProvider.notifier).reset();
                        await ref.read(networkProvider.notifier).reset();
                        await ref.read(strategiesProvider.notifier).reset();
                        await ref.read(transactionsProvider.notifier).reset();

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.resetDataSuccess)),
                          );
                          context.go('/welcome');
                        }
                      },
                      icon: const Icon(Icons.delete_forever_outlined),
                      label: Text(l10n.resetDataBtn),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // About
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.aboutAppTitle, style: textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(l10n.aboutAppDesc, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
