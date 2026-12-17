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
    final isTamil = prefs.languageCode == 'ta';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 880;
            if (isWide) {
              return Row(
                children: [
                  Expanded(flex: 5, child: _HeroBrandPanel(l10n: l10n)),
                  Expanded(
                    flex: 6,
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 540),
                          child: _WelcomeActionCard(
                            l10n: l10n,
                            isTamil: isTamil,
                            onSelectLang: (code) => ref
                                .read(preferencesProvider.notifier)
                                .setLanguage(code),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _MobileHeroHeader(l10n: l10n),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: _WelcomeActionCard(
                        l10n: l10n,
                        isTamil: isTamil,
                        onSelectLang: (code) => ref
                            .read(preferencesProvider.notifier)
                            .setLanguage(code),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroBrandPanel extends StatelessWidget {
  const _HeroBrandPanel({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      height: double.infinity,
      color: AppColors.darkTeal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                child: const Icon(
                  Icons.storefront_rounded,
                  size: 42,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.appName,
                style: textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontSize: 36,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.appTagline,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.lightTeal,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _HighlightRow(
                icon: Icons.route_outlined,
                title: l10n.businessJourneyTitle,
              ),
              const SizedBox(height: AppSpacing.md),
              _HighlightRow(
                icon: Icons.account_balance_wallet_outlined,
                title: l10n.earningsTitle,
              ),
              const SizedBox(height: AppSpacing.md),
              _HighlightRow(
                icon: Icons.translate_rounded,
                title: '${l10n.languageEnglish} & ${l10n.languageTamil}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.lightTeal, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _MobileHeroHeader extends StatelessWidget {
  const _MobileHeroHeader({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      color: AppColors.darkTeal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.storefront_rounded,
              size: 36,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.appName,
            style: textTheme.displaySmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.appTagline,
            style: textTheme.titleMedium?.copyWith(color: AppColors.lightTeal),
          ),
        ],
      ),
    );
  }
}

class _WelcomeActionCard extends StatelessWidget {
  const _WelcomeActionCard({
    required this.l10n,
    required this.isTamil,
    required this.onSelectLang,
  });

  final AppLocalizations l10n;
  final bool isTamil;
  final ValueChanged<String> onSelectLang;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: [
            _LanguageChip(
              label: l10n.languageEnglish,
              selected: !isTamil,
              onTap: () => onSelectLang('en'),
            ),
            _LanguageChip(
              label: l10n.languageTamil,
              selected: isTamil,
              onTap: () => onSelectLang('ta'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AppSectionCard(
          topAccentColor: AppColors.primaryTeal,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.welcomeQuestion,
                style: textTheme.headlineMedium?.copyWith(
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.welcomeSubtitle,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.primaryTeal,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.welcomeIntro,
                style: textTheme.bodyLarge?.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => context.go('/onboarding'),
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
