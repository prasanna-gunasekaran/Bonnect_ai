/// Assistance mode for BConnect AI.
enum AssistanceMode { guided, standard }

/// User's current business journey status from onboarding.
enum BusinessStatus { wantIdea, haveIdea, started, wantToGrow }

/// User's prior business experience.
enum BusinessExperience { completelyNew, someExperience, alreadyRunning }

/// Primary business goal.
enum BusinessGoal {
  additionalIncome,
  startOwnBusiness,
  supportFamily,
  growExisting,
  findCustomers,
  other,
}

/// User profile model prepared for future backend integration.
class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.preferredLanguage,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String preferredLanguage; // 'en' or 'ta'
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfile copyWith({
    String? id,
    String? name,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'preferredLanguage': preferredLanguage,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] as String? ?? 'local_user',
    name: json['name'] as String? ?? '',
    preferredLanguage: json['preferredLanguage'] as String? ?? 'en',
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    updatedAt:
        DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? DateTime.now(),
  );
}

/// Lightweight user preferences persisted via SharedPreferences.
class UserPreferences {
  const UserPreferences({
    this.languageCode = 'en',
    this.assistanceMode = AssistanceMode.guided,
    this.textScaleFactor = 1.0,
    this.reduceMotion = false,
    this.onboardingCompleted = false,
    this.onboardingStep = 0,
  });

  final String languageCode;
  final AssistanceMode assistanceMode;
  final double textScaleFactor;
  final bool reduceMotion;
  final bool onboardingCompleted;
  final int onboardingStep;

  bool get isGuidedMode => assistanceMode == AssistanceMode.guided;

  UserPreferences copyWith({
    String? languageCode,
    AssistanceMode? assistanceMode,
    double? textScaleFactor,
    bool? reduceMotion,
    bool? onboardingCompleted,
    int? onboardingStep,
  }) {
    return UserPreferences(
      languageCode: languageCode ?? this.languageCode,
      assistanceMode: assistanceMode ?? this.assistanceMode,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      onboardingStep: onboardingStep ?? this.onboardingStep,
    );
  }

  Map<String, dynamic> toJson() => {
    'languageCode': languageCode,
    'assistanceMode': assistanceMode.name,
    'textScaleFactor': textScaleFactor,
    'reduceMotion': reduceMotion,
    'onboardingCompleted': onboardingCompleted,
    'onboardingStep': onboardingStep,
  };

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    final String modeName =
        json['assistanceMode'] as String? ?? AssistanceMode.guided.name;
    return UserPreferences(
      languageCode: json['languageCode'] as String? ?? 'en',
      assistanceMode: AssistanceMode.values.firstWhere(
        (m) => m.name == modeName,
        orElse: () => AssistanceMode.guided,
      ),
      textScaleFactor: (json['textScaleFactor'] as num?)?.toDouble() ?? 1.0,
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      onboardingCompleted: json['onboardingCompleted'] as bool? ?? false,
      onboardingStep: json['onboardingStep'] as int? ?? 0,
    );
  }
}
