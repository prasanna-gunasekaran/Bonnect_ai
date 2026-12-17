/// Phase-wise growth strategy categories.
enum StrategyCategory {
  beforeLaunch,
  launchBusiness,
  findNewCustomers,
  keepExistingCustomers,
  improveBusiness,
  expandBusiness,
}

/// Specific strategy topics for future AI personalisation.
enum StrategyTopic {
  branding,
  pricing,
  socialMediaMarketing,
  localPromotions,
  customerEngagement,
  productImprovement,
  festivalCampaigns,
  businessExpansion,
}

/// Reusable business growth strategy model.
class BusinessStrategy {
  const BusinessStrategy({
    required this.id,
    required this.titleEn,
    required this.titleTa,
    required this.summaryEn,
    required this.summaryTa,
    required this.category,
    required this.topic,
    required this.stepsEn,
    required this.stepsTa,
    this.estimatedBudgetInr,
    this.isSaved = false,
    this.isCompleted = false,
    this.isSampleContent = true,
  });

  final String id;
  final String titleEn;
  final String titleTa;
  final String summaryEn;
  final String summaryTa;
  final StrategyCategory category;
  final StrategyTopic topic;
  final List<String> stepsEn;
  final List<String> stepsTa;
  final double? estimatedBudgetInr;
  final bool isSaved;
  final bool isCompleted;
  final bool isSampleContent;

  String title(String languageCode) => languageCode == 'ta' ? titleTa : titleEn;
  String summary(String languageCode) =>
      languageCode == 'ta' ? summaryTa : summaryEn;
  List<String> steps(String languageCode) =>
      languageCode == 'ta' ? stepsTa : stepsEn;

  BusinessStrategy copyWith({bool? isSaved, bool? isCompleted}) {
    return BusinessStrategy(
      id: id,
      titleEn: titleEn,
      titleTa: titleTa,
      summaryEn: summaryEn,
      summaryTa: summaryTa,
      category: category,
      topic: topic,
      stepsEn: stepsEn,
      stepsTa: stepsTa,
      estimatedBudgetInr: estimatedBudgetInr,
      isSaved: isSaved ?? this.isSaved,
      isCompleted: isCompleted ?? this.isCompleted,
      isSampleContent: isSampleContent,
    );
  }
}
