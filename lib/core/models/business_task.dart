/// Priority level for a business task.
enum TaskPriority { low, medium, high }

/// Actionable business task created by the user (or future AI agent).
class BusinessTask {
  const BusinessTask({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
    this.dueDate,
    this.stageNumber,
    this.isAiSuggested = false,
  });

  final String id;
  final String title;
  final String description;
  final TaskPriority priority;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? dueDate;
  final int? stageNumber;
  final bool isAiSuggested;

  BusinessTask copyWith({
    String? title,
    String? description,
    TaskPriority? priority,
    bool? isCompleted,
    DateTime? updatedAt,
    DateTime? dueDate,
    bool clearDueDate = false,
    int? stageNumber,
  }) {
    return BusinessTask(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      stageNumber: stageNumber ?? this.stageNumber,
      isAiSuggested: isAiSuggested,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'priority': priority.name,
    'isCompleted': isCompleted,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'dueDate': dueDate?.toIso8601String(),
    'stageNumber': stageNumber,
    'isAiSuggested': isAiSuggested,
  };

  factory BusinessTask.fromJson(Map<String, dynamic> json) => BusinessTask(
    id: json['id'] as String,
    title: json['title'] as String? ?? '',
    description: json['description'] as String? ?? '',
    priority: TaskPriority.values.firstWhere(
      (p) => p.name == json['priority'],
      orElse: () => TaskPriority.medium,
    ),
    isCompleted: json['isCompleted'] as bool? ?? false,
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    updatedAt:
        DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? DateTime.now(),
    dueDate: json['dueDate'] != null
        ? DateTime.tryParse(json['dueDate'] as String)
        : null,
    stageNumber: json['stageNumber'] as int?,
    isAiSuggested: json['isAiSuggested'] as bool? ?? false,
  );
}

/// Important step (milestone) on the business journey.
class BusinessMilestone {
  const BusinessMilestone({
    required this.id,
    required this.title,
    required this.description,
    required this.stageNumber,
    required this.isReached,
    this.reachedAt,
  });

  final String id;
  final String title;
  final String description;
  final int stageNumber;
  final bool isReached;
  final DateTime? reachedAt;

  BusinessMilestone copyWith({bool? isReached, DateTime? reachedAt}) {
    return BusinessMilestone(
      id: id,
      title: title,
      description: description,
      stageNumber: stageNumber,
      isReached: isReached ?? this.isReached,
      reachedAt: reachedAt ?? this.reachedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'stageNumber': stageNumber,
    'isReached': isReached,
    'reachedAt': reachedAt?.toIso8601String(),
  };

  factory BusinessMilestone.fromJson(Map<String, dynamic> json) =>
      BusinessMilestone(
        id: json['id'] as String,
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        stageNumber: json['stageNumber'] as int? ?? 1,
        isReached: json['isReached'] as bool? ?? false,
        reachedAt: json['reachedAt'] != null
            ? DateTime.tryParse(json['reachedAt'] as String)
            : null,
      );
}
