import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final textTheme = Theme.of(context).textTheme;
    final isTamil = prefs.languageCode == 'ta';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.lg,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.narrowContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Language selector bar at top
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _LanguageChip(
                        label: l10n.languageEnglish,
                        selected: !isTamil,
                        onTap: () => ref
                            .read(preferencesProvider.notifier)
                            .setLanguage('en'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _LanguageChip(
                        label: l10n.languageTamil,
                        selected: isTamil,
                        onTap: () => ref
                            .read(preferencesProvider.notifier)
                            .setLanguage('ta'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Branding Card
                  AppSectionCard(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Semantics(
                          label: '${l10n.appName} - ${l10n.appTagline}',
                          child: Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: AppColors.lightTeal,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: AppColors.primaryTeal.withValues(
                                  alpha: 0.3,
                                ),
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.storefront_rounded,
                              size: 48,
                              color: AppColors.darkTeal,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          l10n.appName,
                          textAlign: TextAlign.center,
                          style: textTheme.displaySmall?.copyWith(
                            color: AppColors.darkTeal,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.appTagline,
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.primaryTeal,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          l10n.welcomeQuestion,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          l10n.welcomeSubtitle,
                          textAlign: TextAlign.center,
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.darkTeal,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          l10n.welcomeIntro,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.secondaryText,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () {
                              context.go('/onboarding');
                            },
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: Text(l10n.getStarted),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(double.infinity, 58),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.lightTeal,
        side: BorderSide(
          color: selected ? AppColors.primaryTeal : AppColors.border,
          width: selected ? 1.5 : 1,
        ),
        labelStyle: TextStyle(
          color: selected ? AppColors.darkTeal : AppColors.primaryText,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}
