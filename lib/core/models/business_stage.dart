/// Status of a business journey stage.
enum StageStatus { notStarted, inProgress, completed }

/// Represents one of the 10 entrepreneurship journey stages.
class BusinessStage {
  const BusinessStage({
    required this.stageNumber,
    required this.id,
    required this.titleKey,
    required this.summaryKey,
    required this.guidanceKey,
    required this.checklistKeys,
    required this.status,
    this.notes = '',
  });

  final int stageNumber;
  final String id;
  final String titleKey;
  final String summaryKey;
  final String guidanceKey;
  final List<String> checklistKeys;
  final StageStatus status;
  final String notes;

  BusinessStage copyWith({StageStatus? status, String? notes}) {
    return BusinessStage(
      stageNumber: stageNumber,
      id: id,
      titleKey: titleKey,
      summaryKey: summaryKey,
      guidanceKey: guidanceKey,
      checklistKeys: checklistKeys,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
    'stageNumber': stageNumber,
    'id': id,
    'status': status.name,
    'notes': notes,
  };
}
