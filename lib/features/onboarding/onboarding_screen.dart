import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/business_profile.dart';
import '../../core/models/user_profile.dart';
import '../../core/providers/app_providers.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late int _step; // 0..9
  late TextEditingController _nameController;
  late TextEditingController _ideaController;
  late TextEditingController _locationController;
  late TextEditingController _budgetController;
  late TextEditingController _customGoalController;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(preferencesProvider);
    final profile = ref.read(businessProfileProvider);
    _step = prefs.onboardingStep.clamp(0, 9);
    _nameController = TextEditingController(text: profile.ownerName);
    _ideaController = TextEditingController(text: profile.businessIdea);
    _locationController = TextEditingController(text: profile.location);
    _budgetController = TextEditingController(
      text: profile.investmentBudgetInr != null
          ? profile.investmentBudgetInr!.toStringAsFixed(0)
          : '',
    );
    _customGoalController = TextEditingController(text: profile.customGoal);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ideaController.dispose();
    _locationController.dispose();
    _budgetController.dispose();
    _customGoalController.dispose();
    super.dispose();
  }

  List<int> _activeSteps(BusinessProfile profile) {
    // Adapt steps based on business status: skip Business Idea step (index 3)
    // when user says they want to find an idea.
    final steps = <int>[0, 1, 2];
    if (profile.businessStatus != BusinessStatus.wantIdea) {
      steps.add(3);
    }
    steps.addAll([4, 5, 6, 7, 8, 9]);
    return steps;
  }

  Future<void> _saveCurrentInputs() async {
    final profile = ref.read(businessProfileProvider);
    final budgetVal = double.tryParse(_budgetController.text.trim());
    final updated = profile.copyWith(
      ownerName: _nameController.text.trim(),
      businessIdea: _ideaController.text.trim(),
      location: _locationController.text.trim(),
      investmentBudgetInr: budgetVal,
      clearInvestmentBudget:
          budgetVal == null && profile.budgetRangeKey == null,
      customGoal: _customGoalController.text.trim(),
    );
    await ref.read(businessProfileProvider.notifier).updateProfile(updated);
  }

  Future<void> _goNext() async {
    await _saveCurrentInputs();
    final profile = ref.read(businessProfileProvider);
    final steps = _activeSteps(profile);
    final currentIdx = steps.indexOf(_step);
    if (currentIdx < steps.length - 1) {
      final nextStep = steps[currentIdx + 1];
      setState(() => _step = nextStep);
      await ref.read(preferencesProvider.notifier).setOnboardingStep(nextStep);
    }
  }

  Future<void> _goBack() async {
    await _saveCurrentInputs();
    final profile = ref.read(businessProfileProvider);
    final steps = _activeSteps(profile);
    final currentIdx = steps.indexOf(_step);
    if (currentIdx > 0) {
      final prevStep = steps[currentIdx - 1];
      setState(() => _step = prevStep);
      await ref.read(preferencesProvider.notifier).setOnboardingStep(prevStep);
    } else {
      if (mounted) context.go('/welcome');
    }
  }

  Future<void> _jumpToStep(int targetStep) async {
    await _saveCurrentInputs();
    setState(() => _step = targetStep);
    await ref.read(preferencesProvider.notifier).setOnboardingStep(targetStep);
  }

  Future<void> _finishOnboarding() async {
    await _saveCurrentInputs();
    final profile = ref.read(businessProfileProvider);
    // Set initial business stage based on status
    int initialStage = 1;
    if (profile.businessStatus == BusinessStatus.haveIdea) {
      initialStage = 2;
    } else if (profile.businessStatus == BusinessStatus.started) {
      initialStage = 6;
    } else if (profile.businessStatus == BusinessStatus.wantToGrow) {
      initialStage = 10;
    }
    await ref
        .read(businessProfileProvider.notifier)
        .updateProfile(profile.copyWith(currentStageNumber: initialStage));
    await ref.read(preferencesProvider.notifier).completeOnboarding();
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final profile = ref.watch(businessProfileProvider);
    final activeSteps = _activeSteps(profile);
    final displayIndex = (activeSteps.indexOf(_step) + 1).clamp(
      1,
      activeSteps.length,
    );
    final totalSteps = activeSteps.length;
    final progress = displayIndex / totalSteps;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.backBtn,
          onPressed: _goBack,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.onboardingStepOf(displayIndex, totalSteps)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Semantics(
            label: l10n.onboardingStepOf(displayIndex, totalSteps),
            value: '${(progress * 100).round()}%',
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: AppColors.lightTeal,
              color: AppColors.primaryTeal,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 880;
            final questionCard = AppSectionCard(
              topAccentColor: AppColors.primaryTeal,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildStepContent(context, l10n, prefs, profile),
                  const SizedBox(height: AppSpacing.lg),
                  if (_step != 0 && _step != 9) ...[
                    const VoiceControlsRow(compact: true),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  _buildNavigationButtons(context, l10n),
                ],
              ),
            );

            if (!isWide) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.lg,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSpacing.narrowContentWidth,
                    ),
                    child: questionCard,
                  ),
                ),
              );
            }

            return Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                    height: double.infinity,
                    color: AppColors.lightTeal,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 360),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 72,
                              height: 72,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  CircularProgressIndicator(
                                    value: progress,
                                    strokeWidth: 6,
                                    backgroundColor: Colors.white,
                                    color: AppColors.primaryTeal,
                                  ),
                                  Center(
                                    child: Text(
                                      '${(progress * 100).round()}%',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(color: AppColors.darkTeal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              l10n.onboardingStepOf(displayIndex, totalSteps),
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: AppColors.primaryTeal),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.appName,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(color: AppColors.darkTeal),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              l10n.reminderLocalSave,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(color: AppColors.darkTeal),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSpacing.narrowContentWidth,
                        ),
                        child: questionCard,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNavigationButtons(BuildContext context, AppLocalizations l10n) {
    if (_step == 9) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton.icon(
            onPressed: _finishOnboarding,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: Text(l10n.confirmAndStart),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(onPressed: _goBack, child: Text(l10n.backBtn)),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(onPressed: _goBack, child: Text(l10n.backBtn)),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          flex: 2,
          child: FilledButton.icon(
            onPressed: _goNext,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text(l10n.continueBtn),
          ),
        ),
      ],
    );
  }

  Widget _buildStepContent(
    BuildContext context,
    AppLocalizations l10n,
    UserPreferences prefs,
    BusinessProfile profile,
  ) {
    final textTheme = Theme.of(context).textTheme;

    switch (_step) {
      // STEP 1: LANGUAGE
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.chooseLanguage, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.chooseLanguageHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            _OptionTile(
              title: l10n.languageEnglish,
              subtitle: 'English interface',
              selected: prefs.languageCode == 'en',
              onTap: () =>
                  ref.read(preferencesProvider.notifier).setLanguage('en'),
            ),
            const SizedBox(height: AppSpacing.md),
            _OptionTile(
              title: l10n.languageTamil,
              subtitle: 'தமிழ் மொழி',
              selected: prefs.languageCode == 'ta',
              onTap: () =>
                  ref.read(preferencesProvider.notifier).setLanguage('ta'),
            ),
          ],
        );

      // STEP 2: USER NAME
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingNameTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingNameHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.onboardingNameLabel,
                prefixIcon: const Icon(Icons.person_outline_rounded),
              ),
              onSubmitted: (_) => _goNext(),
            ),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  _nameController.clear();
                  _goNext();
                },
                child: Text(l10n.skipForNow),
              ),
            ),
          ],
        );

      // STEP 3: BUSINESS STATUS
      case 2:
        final options = [
          (
            BusinessStatus.wantIdea,
            l10n.statusWantIdea,
            Icons.lightbulb_outline,
          ),
          (
            BusinessStatus.haveIdea,
            l10n.statusHaveIdea,
            Icons.edit_note_rounded,
          ),
          (
            BusinessStatus.started,
            l10n.statusStarted,
            Icons.storefront_outlined,
          ),
          (
            BusinessStatus.wantToGrow,
            l10n.statusWantToGrow,
            Icons.trending_up_rounded,
          ),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingStatusTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingStatusHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            for (final item in options) ...[
              _OptionTile(
                title: item.$2,
                icon: item.$3,
                selected: profile.businessStatus == item.$1,
                onTap: () {
                  final updated = profile.copyWith(
                    businessStatus: item.$1,
                    ideaNotSure: item.$1 == BusinessStatus.wantIdea
                        ? true
                        : profile.ideaNotSure,
                  );
                  ref
                      .read(businessProfileProvider.notifier)
                      .updateProfile(updated);
                },
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        );

      // STEP 4: BUSINESS IDEA
      case 3:
        final examples = [
          l10n.exampleTailoring,
          l10n.exampleFood,
          l10n.exampleGrocery,
          l10n.exampleCrafts,
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingIdeaTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingIdeaHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _ideaController,
              decoration: InputDecoration(
                labelText: l10n.onboardingIdeaLabel,
                prefixIcon: const Icon(Icons.business_center_outlined),
              ),
              onChanged: (_) {
                if (profile.ideaNotSure) {
                  ref
                      .read(businessProfileProvider.notifier)
                      .updateProfile(profile.copyWith(ideaNotSure: false));
                }
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.onboardingIdeaExamples, style: textTheme.labelMedium),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final ex in examples)
                  ActionChip(
                    label: Text(ex),
                    onPressed: () {
                      _ideaController.text = ex;
                      ref
                          .read(businessProfileProvider.notifier)
                          .updateProfile(
                            profile.copyWith(
                              businessIdea: ex,
                              ideaNotSure: false,
                            ),
                          );
                    },
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            _OptionTile(
              title: l10n.notSureYet,
              selected: profile.ideaNotSure,
              onTap: () {
                _ideaController.clear();
                ref
                    .read(businessProfileProvider.notifier)
                    .updateProfile(
                      profile.copyWith(businessIdea: '', ideaNotSure: true),
                    );
              },
            ),
          ],
        );

      // STEP 5: BUSINESS LOCATION
      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingLocationTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingLocationHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _locationController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.onboardingLocationLabel,
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),
              onSubmitted: (_) => _goNext(),
            ),
          ],
        );

      // STEP 6: INVESTMENT BUDGET
      case 5:
        final ranges = [
          ('under_10k', l10n.budgetRangeUnder10k, 10000.0),
          ('10k_50k', l10n.budgetRange10kTo50k, 30000.0),
          ('50k_2l', l10n.budgetRange50kTo2L, 100000.0),
          ('above_2l', l10n.budgetRangeAbove2L, 250000.0),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingBudgetTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingBudgetHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            for (final r in ranges) ...[
              _OptionTile(
                title: r.$2,
                selected:
                    !profile.budgetNotSure && profile.budgetRangeKey == r.$1,
                onTap: () {
                  _budgetController.text = r.$3.toStringAsFixed(0);
                  ref
                      .read(businessProfileProvider.notifier)
                      .updateProfile(
                        profile.copyWith(
                          budgetRangeKey: r.$1,
                          investmentBudgetInr: r.$3,
                          budgetNotSure: false,
                        ),
                      );
                },
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _budgetController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.budgetCustomLabel,
                prefixIcon: const Icon(Icons.currency_rupee_rounded),
              ),
              onChanged: (val) {
                final parsed = double.tryParse(val);
                ref
                    .read(businessProfileProvider.notifier)
                    .updateProfile(
                      profile.copyWith(
                        investmentBudgetInr: parsed,
                        clearInvestmentBudget: parsed == null,
                        budgetRangeKey: null,
                        budgetNotSure: false,
                      ),
                    );
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            _OptionTile(
              title: l10n.notSureYet,
              selected: profile.budgetNotSure,
              onTap: () {
                _budgetController.clear();
                ref
                    .read(businessProfileProvider.notifier)
                    .updateProfile(
                      profile.copyWith(
                        clearInvestmentBudget: true,
                        budgetRangeKey: null,
                        budgetNotSure: true,
                      ),
                    );
              },
            ),
          ],
        );

      // STEP 7: BUSINESS EXPERIENCE
      case 6:
        final expOptions = [
          (BusinessExperience.completelyNew, l10n.expCompletelyNew),
          (BusinessExperience.someExperience, l10n.expSomeExperience),
          (BusinessExperience.alreadyRunning, l10n.expAlreadyRunning),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.onboardingExperienceTitle,
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingExperienceHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            for (final item in expOptions) ...[
              _OptionTile(
                title: item.$2,
                selected: profile.experience == item.$1,
                onTap: () => ref
                    .read(businessProfileProvider.notifier)
                    .updateProfile(profile.copyWith(experience: item.$1)),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        );

      // STEP 8: BUSINESS GOAL
      case 7:
        final goalOptions = [
          (BusinessGoal.additionalIncome, l10n.goalAdditionalIncome),
          (BusinessGoal.startOwnBusiness, l10n.goalStartOwn),
          (BusinessGoal.supportFamily, l10n.goalSupportFamily),
          (BusinessGoal.growExisting, l10n.goalGrowExisting),
          (BusinessGoal.findCustomers, l10n.goalFindCustomers),
          (BusinessGoal.other, l10n.goalOther),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingGoalTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingGoalHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            for (final item in goalOptions) ...[
              _OptionTile(
                title: item.$2,
                selected: profile.goal == item.$1,
                onTap: () => ref
                    .read(businessProfileProvider.notifier)
                    .updateProfile(profile.copyWith(goal: item.$1)),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            if (profile.goal == BusinessGoal.other) ...[
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _customGoalController,
                decoration: InputDecoration(labelText: l10n.goalCustomLabel),
              ),
            ],
          ],
        );

      // STEP 9: ASSISTANCE MODE
      case 8:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingModeTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingModeHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            _OptionTile(
              title: l10n.guidedModeTitle,
              subtitle: l10n.guidedModeDesc,
              icon: Icons.assistant_direction_rounded,
              selected: prefs.assistanceMode == AssistanceMode.guided,
              onTap: () => ref
                  .read(preferencesProvider.notifier)
                  .setAssistanceMode(AssistanceMode.guided),
            ),
            const SizedBox(height: AppSpacing.md),
            _OptionTile(
              title: l10n.standardModeTitle,
              subtitle: l10n.standardModeDesc,
              icon: Icons.dashboard_customize_outlined,
              selected: prefs.assistanceMode == AssistanceMode.standard,
              onTap: () => ref
                  .read(preferencesProvider.notifier)
                  .setAssistanceMode(AssistanceMode.standard),
            ),
          ],
        );

      // STEP 10: REVIEW PROFILE
      default:
        final budgetDisplay = profile.budgetNotSure
            ? l10n.notSureYet
            : (profile.investmentBudgetInr != null
                  ? CurrencyFormatter.formatInr(profile.investmentBudgetInr!)
                  : l10n.budgetNotSet);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.onboardingReviewTitle, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.onboardingReviewHint, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            _ReviewRow(
              label: l10n.chooseLanguage,
              value: prefs.languageCode == 'ta'
                  ? l10n.languageTamil
                  : l10n.languageEnglish,
              onEdit: () => _jumpToStep(0),
              editLabel: l10n.editBtn,
            ),
            _ReviewRow(
              label: l10n.onboardingNameLabel,
              value: profile.ownerName.isEmpty
                  ? l10n.skipForNow
                  : profile.ownerName,
              onEdit: () => _jumpToStep(1),
              editLabel: l10n.editBtn,
            ),
            _ReviewRow(
              label: l10n.onboardingIdeaLabel,
              value: profile.ideaNotSure || profile.businessIdea.isEmpty
                  ? l10n.notSureYet
                  : profile.businessIdea,
              onEdit: () => _jumpToStep(
                profile.businessStatus == BusinessStatus.wantIdea ? 2 : 3,
              ),
              editLabel: l10n.editBtn,
            ),
            _ReviewRow(
              label: l10n.onboardingLocationLabel,
              value: profile.location.isEmpty ? '-' : profile.location,
              onEdit: () => _jumpToStep(4),
              editLabel: l10n.editBtn,
            ),
            _ReviewRow(
              label: l10n.budgetLabel,
              value: budgetDisplay,
              onEdit: () => _jumpToStep(5),
              editLabel: l10n.editBtn,
            ),
            _ReviewRow(
              label: l10n.interfaceModeLabel,
              value: prefs.isGuidedMode
                  ? l10n.guidedModeTitle
                  : l10n.standardModeTitle,
              onEdit: () => _jumpToStep(8),
              editLabel: l10n.editBtn,
            ),
          ],
        );
    }
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadii.buttonRadius,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.lightTeal : AppColors.surface,
            borderRadius: AppRadii.buttonRadius,
            border: Border.all(
              color: selected ? AppColors.primaryTeal : AppColors.border,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  color: selected
                      ? AppColors.darkTeal
                      : AppColors.secondaryText,
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: selected
                            ? AppColors.darkTeal
                            : AppColors.primaryText,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(subtitle!, style: textTheme.bodyMedium),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected
                    ? AppColors.primaryTeal
                    : AppColors.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.label,
    required this.value,
    required this.onEdit,
    required this.editLabel,
  });

  final String label;
  final String value;
  final VoidCallback onEdit;
  final String editLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: AppRadii.buttonRadius,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: textTheme.labelMedium),
                  const SizedBox(height: 2),
                  Text(value, style: textTheme.titleMedium),
                ],
              ),
            ),
            TextButton(onPressed: onEdit, child: Text(editLabel)),
          ],
        ),
      ),
    );
  }
}
