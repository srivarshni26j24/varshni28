class ProcedureStep {
  const ProcedureStep({
    required this.order,
    required this.title,
    required this.description,
    required this.estimatedTime,
    this.tip,
  });

  final int order;
  final String title;
  final String description;
  final String estimatedTime;
  final String? tip;
}

class RequiredDocument {
  const RequiredDocument({
    required this.id,
    required this.name,
    required this.details,
    this.isMandatory = true,
  });

  final String id;
  final String name;
  final String details;
  final bool isMandatory;
}

class GovernmentService {
  const GovernmentService({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.shortSummary,
    required this.department,
    required this.estimatedTimeline,
    required this.estimatedFee,
    required this.mode,
    required this.officialPortalUrl,
    required this.requiredDocuments,
    required this.steps,
    this.isPopular = false,
  });

  final String id;
  final String categoryId;
  final String title;
  final String shortSummary;
  final String department;
  final String estimatedTimeline;
  final String estimatedFee;
  final String mode; // e.g., "Online + In-person", "Online"
  final String officialPortalUrl;
  final List<RequiredDocument> requiredDocuments;
  final List<ProcedureStep> steps;
  final bool isPopular;
}
