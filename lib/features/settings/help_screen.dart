import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class HelpScreen extends ConsumerWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final isTamil = prefs.languageCode == 'ta';
    final textTheme = Theme.of(context).textTheme;

    final glossary = isTamil
        ? const [
            (
              'முதலீட்டுச் செலவு (Capital Expenditure)',
              'தொழில் தொடங்கத் தேவையான பணம்',
            ),
            (
              'சந்தைப் பிரிவு (Market Segmentation)',
              'உங்கள் பொருட்களை யார் வாங்குவார்கள்?',
            ),
            ('கொள்முதல் (Procurement)', 'பொருட்கள் எங்கே வாங்குவது'),
            ('இணக்கம் (Compliance)', 'அரசு விதிகள் மற்றும் பதிவுகள்'),
            (
              'வாடிக்கையாளர் சேர்க்கை (Customer Acquisition)',
              'புதிய வாடிக்கையாளர்களைப் பெறுதல்',
            ),
            (
              'சமநிலை (Break-even)',
              'முதலீடு செய்த பணத்தை எப்போது திரும்பப் பெறுவீர்கள்?',
            ),
          ]
        : const [
            ('Capital Expenditure', 'Money needed to start'),
            ('Market Segmentation', 'Who will buy your products?'),
            ('Procurement', 'Where to buy materials'),
            ('Compliance', 'Government rules and registrations'),
            ('Customer Acquisition', 'Find new customers'),
            ('Customer Retention', 'Keep your customers'),
            ('Break-even', 'When will you recover your investment?'),
            ('Financial Analytics', 'Understand your earnings'),
            ('Milestones', 'Important steps'),
          ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l10n.helpTitle)),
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
                    Text(
                      l10n.helpTerminologyTitle,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (final entry in glossary) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.translate_rounded,
                              size: 20,
                              color: AppColors.primaryTeal,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(entry.$1, style: textTheme.titleMedium),
                                  Text(entry.$2, style: textTheme.bodyMedium),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.accessibilitySection,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const VoiceControlsRow(),
                    const SizedBox(height: AppSpacing.md),
                    Phase1NoticeBanner(message: l10n.localStorageNotice),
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
