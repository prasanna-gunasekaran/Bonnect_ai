import 'business_profile.dart';

/// Specialised future AI agents.
enum AIAgentType {
  orchestrator,
  businessPlanning,
  networking,
  governmentAndCompliance,
  development,
  marketing,
  financial,
}

/// Structured AI request carrying shared business context.
class AIRequest {
  const AIRequest({
    required this.id,
    required this.query,
    required this.languageCode,
    required this.businessContext,
    required this.targetAgent,
    required this.timestamp,
    this.moduleSource,
  });

  final String id;
  final String query;
  final String languageCode;
  final BusinessProfile businessContext;
  final AIAgentType targetAgent;
  final DateTime timestamp;
  final String? moduleSource;

  Map<String, dynamic> toJson() => {
    'id': id,
    'query': query,
    'languageCode': languageCode,
    'businessContext': businessContext.toJson(),
    'targetAgent': targetAgent.name,
    'timestamp': timestamp.toIso8601String(),
    'moduleSource': moduleSource,
  };
}

/// Structured AI response prepared for future RAG & tool-calling integration.
class AIResponse {
  const AIResponse({
    required this.requestId,
    required this.agentType,
    required this.message,
    required this.isLiveAi,
    required this.sources,
    required this.suggestedActions,
    required this.requiresUserConfirmation,
    required this.timestamp,
  });

  final String requestId;
  final AIAgentType agentType;
  final String message;
  final bool isLiveAi;
  final List<String> sources;
  final List<String> suggestedActions;
  final bool requiresUserConfirmation;
  final DateTime timestamp;
}
