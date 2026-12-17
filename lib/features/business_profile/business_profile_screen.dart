import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_tokens.dart';
import '../../core/models/user_profile.dart';
import '../../core/providers/app_providers.dart';
import '../../core/widgets/accessible_widgets.dart';
import '../../l10n/app_localizations.dart';

class BusinessProfileScreen extends ConsumerStatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  ConsumerState<BusinessProfileScreen> createState() =>
      _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends ConsumerState<BusinessProfileScreen> {
  late TextEditingController _ownerCtrl;
  late TextEditingController _nameCtrl;
  late TextEditingController _typeCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _locationCtrl;
  late TextEditingController _budgetCtrl;
  late int _stageNumber;
  late BusinessExperience _experience;
  late BusinessGoal _goal;

  @override
  void initState() {
    super.initState();
    final p = ref.read(businessProfileProvider);
    _ownerCtrl = TextEditingController(text: p.ownerName);
    _nameCtrl = TextEditingController(text: p.businessName);
    _typeCtrl = TextEditingController(
      text: p.businessType.isNotEmpty ? p.businessType : p.businessIdea,
    );
    _descCtrl = TextEditingController(text: p.businessDescription);
    _locationCtrl = TextEditingController(text: p.location);
    _budgetCtrl = TextEditingController(
      text: p.investmentBudgetInr != null
          ? p.investmentBudgetInr!.toStringAsFixed(0)
          : '',
    );
    _stageNumber = p.currentStageNumber;
    _experience = p.experience;
    _goal = p.goal;
  }

  @override
  void dispose() {
    _ownerCtrl.dispose();
    _nameCtrl.dispose();
    _typeCtrl.dispose();
    _descCtrl.dispose();
    _locationCtrl.dispose();
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final current = ref.read(businessProfileProvider);
    final parsedBudget = double.tryParse(_budgetCtrl.text.trim());
    await ref
        .read(businessProfileProvider.notifier)
        .updateProfile(
          current.copyWith(
            ownerName: _ownerCtrl.text.trim(),
            businessName: _nameCtrl.text.trim(),
            businessType: _typeCtrl.text.trim(),
            businessIdea: _typeCtrl.text.trim(),
            businessDescription: _descCtrl.text.trim(),
            location: _locationCtrl.text.trim(),
            investmentBudgetInr: parsedBudget,
            clearInvestmentBudget: parsedBudget == null,
            budgetNotSure: parsedBudget == null,
            currentStageNumber: _stageNumber,
            experience: _experience,
            goal: _goal,
          ),
        );
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.saveProfileSuccess)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: SingleChildScrollView(
        child: ResponsivePageContainer(
          maxWidth: AppSpacing.narrowContentWidth,
          child: AppSectionCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.profileSubtitle, style: textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.lg),
                TextField(
                  controller: _ownerCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.onboardingNameLabel,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.businessNameLabel,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _typeCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.businessTypeLabel,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _descCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.businessDescLabel,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _locationCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.onboardingLocationLabel,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _budgetCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.budgetLabel,
                    prefixIcon: const Icon(Icons.currency_rupee_rounded),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<int>(
                  initialValue: _stageNumber,
                  decoration: InputDecoration(
                    labelText: l10n.currentStageLabel,
                  ),
                  items: [
                    for (int i = 1; i <= 10; i++)
                      DropdownMenuItem(
                        value: i,
                        child: Text(l10n.stageLabel(i)),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _stageNumber = v);
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<BusinessExperience>(
                  initialValue: _experience,
                  decoration: InputDecoration(
                    labelText: l10n.onboardingExperienceTitle,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: BusinessExperience.completelyNew,
                      child: Text(l10n.expCompletelyNew),
                    ),
                    DropdownMenuItem(
                      value: BusinessExperience.someExperience,
                      child: Text(l10n.expSomeExperience),
                    ),
                    DropdownMenuItem(
                      value: BusinessExperience.alreadyRunning,
                      child: Text(l10n.expAlreadyRunning),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _experience = v);
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<BusinessGoal>(
                  initialValue: _goal,
                  decoration: InputDecoration(
                    labelText: l10n.onboardingGoalTitle,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: BusinessGoal.additionalIncome,
                      child: Text(l10n.goalAdditionalIncome),
                    ),
                    DropdownMenuItem(
                      value: BusinessGoal.startOwnBusiness,
                      child: Text(l10n.goalStartOwn),
                    ),
                    DropdownMenuItem(
                      value: BusinessGoal.supportFamily,
                      child: Text(l10n.goalSupportFamily),
                    ),
                    DropdownMenuItem(
                      value: BusinessGoal.growExisting,
                      child: Text(l10n.goalGrowExisting),
                    ),
                    DropdownMenuItem(
                      value: BusinessGoal.findCustomers,
                      child: Text(l10n.goalFindCustomers),
                    ),
                    DropdownMenuItem(
                      value: BusinessGoal.other,
                      child: Text(l10n.goalOther),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _goal = v);
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(l10n.saveBtn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
