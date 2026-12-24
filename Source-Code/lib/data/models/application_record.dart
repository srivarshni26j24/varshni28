enum ApplicationStatus {
  preparing,
  submitted,
  completed;

  String get label => switch (this) {
        ApplicationStatus.preparing => 'Preparing',
        ApplicationStatus.submitted => 'Submitted',
        ApplicationStatus.completed => 'Completed',
      };
}

class ApplicationRecord {
  const ApplicationRecord({
    required this.id,
    required this.serviceId,
    required this.startedAt,
    required this.checkedDocumentIds,
    required this.completedStepOrders,
    required this.status,
    this.notes = '',
  });

  final String id;
  final String serviceId;
  final DateTime startedAt;
  final List<String> checkedDocumentIds;
  final List<int> completedStepOrders;
  final ApplicationStatus status;
  final String notes;

  double calculateProgress({
    required int totalDocuments,
    required int totalSteps,
  }) {
    final totalItems = totalDocuments + totalSteps;
    if (totalItems == 0) return 0.0;
    final doneItems = checkedDocumentIds.length + completedStepOrders.length;
    return (doneItems / totalItems).clamp(0.0, 1.0);
  }

  ApplicationRecord copyWith({
    List<String>? checkedDocumentIds,
    List<int>? completedStepOrders,
    ApplicationStatus? status,
    String? notes,
  }) {
    return ApplicationRecord(
      id: id,
      serviceId: serviceId,
      startedAt: startedAt,
      checkedDocumentIds: checkedDocumentIds ?? this.checkedDocumentIds,
      completedStepOrders: completedStepOrders ?? this.completedStepOrders,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceId': serviceId,
        'startedAt': startedAt.toIso8601String(),
        'checkedDocumentIds': checkedDocumentIds,
        'completedStepOrders': completedStepOrders,
        'status': status.name,
        'notes': notes,
      };

  factory ApplicationRecord.fromJson(Map<String, dynamic> json) {
    final statusName = json['status'] as String? ?? ApplicationStatus.preparing.name;
    final parsedStatus = ApplicationStatus.values.firstWhere(
      (s) => s.name == statusName,
      orElse: () => ApplicationStatus.preparing,
    );

    return ApplicationRecord(
      id: json['id'] as String,
      serviceId: json['serviceId'] as String,
      startedAt: DateTime.tryParse(json['startedAt'] as String? ?? '') ??
          DateTime.now(),
      checkedDocumentIds:
          (json['checkedDocumentIds'] as List<dynamic>? ?? const [])
              .cast<String>(),
      completedStepOrders:
          (json['completedStepOrders'] as List<dynamic>? ?? const [])
              .map((e) => (e as num).toInt())
              .toList(),
      status: parsedStatus,
      notes: json['notes'] as String? ?? '',
    );
  }
}
