import 'user_profile.dart';

/// Shared business profile accessed by all modules and future AI agents.
class BusinessProfile {
  const BusinessProfile({
    required this.id,
    required this.ownerName,
    required this.businessName,
    required this.businessIdea,
    required this.businessDescription,
    required this.businessType,
    required this.location,
    required this.investmentBudgetInr,
    required this.budgetRangeKey,
    required this.budgetNotSure,
    required this.ideaNotSure,
    required this.businessStatus,
    required this.experience,
    required this.goal,
    required this.customGoal,
    required this.currentStageNumber,
    required this.updatedAt,
  });

  final String id;
  final String ownerName;
  final String businessName;
  final String businessIdea;
  final String businessDescription;
  final String businessType;
  final String location;
  final double? investmentBudgetInr;
  final String? budgetRangeKey;
  final bool budgetNotSure;
  final bool ideaNotSure;
  final BusinessStatus businessStatus;
  final BusinessExperience experience;
  final BusinessGoal goal;
  final String customGoal;
  final int currentStageNumber; // 1 to 10
  final DateTime updatedAt;

  factory BusinessProfile.empty() => BusinessProfile(
    id: 'local_business_1',
    ownerName: '',
    businessName: '',
    businessIdea: '',
    businessDescription: '',
    businessType: '',
    location: '',
    investmentBudgetInr: null,
    budgetRangeKey: null,
    budgetNotSure: false,
    ideaNotSure: false,
    businessStatus: BusinessStatus.wantIdea,
    experience: BusinessExperience.completelyNew,
    goal: BusinessGoal.startOwnBusiness,
    customGoal: '',
    currentStageNumber: 1,
    updatedAt: DateTime.now(),
  );

  BusinessProfile copyWith({
    String? id,
    String? ownerName,
    String? businessName,
    String? businessIdea,
    String? businessDescription,
    String? businessType,
    String? location,
    double? investmentBudgetInr,
    bool clearInvestmentBudget = false,
    String? budgetRangeKey,
    bool? budgetNotSure,
    bool? ideaNotSure,
    BusinessStatus? businessStatus,
    BusinessExperience? experience,
    BusinessGoal? goal,
    String? customGoal,
    int? currentStageNumber,
    DateTime? updatedAt,
  }) {
    return BusinessProfile(
      id: id ?? this.id,
      ownerName: ownerName ?? this.ownerName,
      businessName: businessName ?? this.businessName,
      businessIdea: businessIdea ?? this.businessIdea,
      businessDescription: businessDescription ?? this.businessDescription,
      businessType: businessType ?? this.businessType,
      location: location ?? this.location,
      investmentBudgetInr: clearInvestmentBudget
          ? null
          : (investmentBudgetInr ?? this.investmentBudgetInr),
      budgetRangeKey: budgetRangeKey ?? this.budgetRangeKey,
      budgetNotSure: budgetNotSure ?? this.budgetNotSure,
      ideaNotSure: ideaNotSure ?? this.ideaNotSure,
      businessStatus: businessStatus ?? this.businessStatus,
      experience: experience ?? this.experience,
      goal: goal ?? this.goal,
      customGoal: customGoal ?? this.customGoal,
      currentStageNumber: currentStageNumber ?? this.currentStageNumber,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'ownerName': ownerName,
    'businessName': businessName,
    'businessIdea': businessIdea,
    'businessDescription': businessDescription,
    'businessType': businessType,
    'location': location,
    'investmentBudgetInr': investmentBudgetInr,
    'budgetRangeKey': budgetRangeKey,
    'budgetNotSure': budgetNotSure,
    'ideaNotSure': ideaNotSure,
    'businessStatus': businessStatus.name,
    'experience': experience.name,
    'goal': goal.name,
    'customGoal': customGoal,
    'currentStageNumber': currentStageNumber,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory BusinessProfile.fromJson(Map<String, dynamic> json) {
    return BusinessProfile(
      id: json['id'] as String? ?? 'local_business_1',
      ownerName: json['ownerName'] as String? ?? '',
      businessName: json['businessName'] as String? ?? '',
      businessIdea: json['businessIdea'] as String? ?? '',
      businessDescription: json['businessDescription'] as String? ?? '',
      businessType: json['businessType'] as String? ?? '',
      location: json['location'] as String? ?? '',
      investmentBudgetInr: (json['investmentBudgetInr'] as num?)?.toDouble(),
      budgetRangeKey: json['budgetRangeKey'] as String?,
      budgetNotSure: json['budgetNotSure'] as bool? ?? false,
      ideaNotSure: json['ideaNotSure'] as bool? ?? false,
      businessStatus: BusinessStatus.values.firstWhere(
        (s) => s.name == json['businessStatus'],
        orElse: () => BusinessStatus.wantIdea,
      ),
      experience: BusinessExperience.values.firstWhere(
        (e) => e.name == json['experience'],
        orElse: () => BusinessExperience.completelyNew,
      ),
      goal: BusinessGoal.values.firstWhere(
        (g) => g.name == json['goal'],
        orElse: () => BusinessGoal.startOwnBusiness,
      ),
      customGoal: json['customGoal'] as String? ?? '',
      currentStageNumber: json['currentStageNumber'] as int? ?? 1,
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
