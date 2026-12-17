import '../models/ai_models.dart';
import '../models/business_profile.dart';
import '../models/business_stage.dart';
import '../models/financial_models.dart';
import '../models/network_recommendation.dart';
import '../models/user_profile.dart';

/// Central AI Orchestrator interface for Phase 2+ Gemini & FastAPI integration.
abstract class AICentralOrchestrator {
  bool get isLiveAiAvailable;
  Future<AIResponse> processRequest(AIRequest request);
}

/// Specialised AI agent interface sharing the same BusinessProfile context.
abstract class SpecialisedAIAgent {
  AIAgentType get agentType;
  Future<AIResponse> handle(AIRequest request);
}

abstract class BusinessPlanningAgent extends SpecialisedAIAgent {}

abstract class NetworkingAgent extends SpecialisedAIAgent {}

abstract class GovernmentComplianceAgent extends SpecialisedAIAgent {}

abstract class DevelopmentAgent extends SpecialisedAIAgent {}

abstract class MarketingAgent extends SpecialisedAIAgent {}

abstract class FinancialAgent extends SpecialisedAIAgent {}

/// Speech-to-Text service interface for future regional voice input.
abstract class SpeechToTextService {
  bool get isAvailable;
  Future<String?> listen({required String languageCode});
  Future<void> stop();
}

/// Text-to-Speech service interface for future regional read-aloud.
abstract class TextToSpeechService {
  bool get isAvailable;
  Future<void> speak({required String text, required String languageCode});
  Future<void> stop();
}

/// RAG retrieval interface for future pgvector / Supabase knowledge lookup.
abstract class RagRetrievalService {
  Future<List<String>> retrieveSources({
    required String query,
    required String languageCode,
  });
}

/// Location-based business discovery interface for Phase 2+.
abstract class LocationDiscoveryService {
  Future<List<NetworkRecommendation>> discover({
    required BusinessProfile profile,
    NetworkCategory? category,
    String? locationQuery,
  });
}

/// Deterministic financial calculation service.
/// Financial totals are always computed by programmed logic, never by AI.
class FinancialCalculationService {
  const FinancialCalculationService();

  FinancialSummary summarize(List<FinancialTransaction> transactions) {
    double totalIncome = 0;
    double totalExpense = 0;
    final Map<String, _MonthAcc> monthMap = {};

    for (final tx in transactions) {
      if (tx.type == TransactionType.income) {
        totalIncome += tx.amountInr;
      } else {
        totalExpense += tx.amountInr;
      }

      final key = '${tx.date.year}-${tx.date.month.toString().padLeft(2, '0')}';
      final acc = monthMap.putIfAbsent(
        key,
        () => _MonthAcc(tx.date.year, tx.date.month),
      );
      if (tx.type == TransactionType.income) {
        acc.income += tx.amountInr;
      } else {
        acc.expense += tx.amountInr;
      }
    }

    final breakdowns =
        monthMap.values
            .map(
              (m) => MonthlyBreakdown(
                year: m.year,
                month: m.month,
                incomeInr: m.income,
                expenseInr: m.expense,
              ),
            )
            .toList()
          ..sort((a, b) {
            final yearCmp = b.year.compareTo(a.year);
            return yearCmp != 0 ? yearCmp : b.month.compareTo(a.month);
          });

    return FinancialSummary(
      totalIncomeInr: totalIncome,
      totalExpenseInr: totalExpense,
      cashSurplusInr: totalIncome - totalExpense,
      transactionCount: transactions.length,
      monthlyBreakdowns: breakdowns,
    );
  }
}

class _MonthAcc {
  _MonthAcc(this.year, this.month);
  final int year;
  final int month;
  double income = 0;
  double expense = 0;
}

/// Phase 1 deterministic rule-based guidance (clearly labelled as basic guidance, not live AI).
class RuleBasedGuidanceService {
  const RuleBasedGuidanceService();

  int recommendedNextStage({
    required BusinessProfile profile,
    required Map<int, StageStatus> statuses,
  }) {
    for (int stage = 1; stage <= 10; stage++) {
      if (statuses[stage] != StageStatus.completed) {
        if (profile.businessStatus == BusinessStatus.haveIdea && stage == 1) {
          continue;
        }
        if (profile.businessStatus == BusinessStatus.started && stage < 6) {
          continue;
        }
        if (profile.businessStatus == BusinessStatus.wantToGrow && stage < 9) {
          continue;
        }
        return stage;
      }
    }
    return profile.currentStageNumber.clamp(1, 10);
  }
}

/// Phase 1 stub implementations that explicitly report unavailability.
class Phase1SpeechToTextStub implements SpeechToTextService {
  @override
  bool get isAvailable => false;

  @override
  Future<String?> listen({required String languageCode}) async => null;

  @override
  Future<void> stop() async {}
}

class Phase1TextToSpeechStub implements TextToSpeechService {
  @override
  bool get isAvailable => false;

  @override
  Future<void> speak({
    required String text,
    required String languageCode,
  }) async {}

  @override
  Future<void> stop() async {}
}
