import 'package:bconnect_ai/core/models/business_profile.dart';
import 'package:bconnect_ai/core/models/business_stage.dart';
import 'package:bconnect_ai/core/models/business_task.dart';
import 'package:bconnect_ai/core/models/financial_models.dart';
import 'package:bconnect_ai/core/models/user_profile.dart';
import 'package:bconnect_ai/core/services/ai_service_interfaces.dart';
import 'package:bconnect_ai/core/storage/local_storage_service.dart';
import 'package:bconnect_ai/core/utils/currency_formatter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('FinancialCalculationService', () {
    const service = FinancialCalculationService();

    test('returns empty summary when no transactions exist', () {
      final summary = service.summarize([]);
      expect(summary.isEmpty, isTrue);
      expect(summary.totalIncomeInr, 0);
      expect(summary.totalExpenseInr, 0);
      expect(summary.cashSurplusInr, 0);
    });

    test('calculates deterministic totals and monthly breakdowns', () {
      final now = DateTime(2026, 6, 15);
      final prevMonth = DateTime(2026, 5, 10);
      final txs = [
        FinancialTransaction(
          id: '1',
          amountInr: 1500,
          category: 'Sales',
          description: 'Morning sales',
          date: now,
          type: TransactionType.income,
          createdAt: now,
        ),
        FinancialTransaction(
          id: '2',
          amountInr: 600,
          category: 'Materials',
          description: 'Raw items',
          date: now,
          type: TransactionType.expense,
          createdAt: now,
        ),
        FinancialTransaction(
          id: '3',
          amountInr: 1000,
          category: 'Sales',
          description: 'May sales',
          date: prevMonth,
          type: TransactionType.income,
          createdAt: prevMonth,
        ),
      ];

      final summary = service.summarize(txs);
      expect(summary.isEmpty, isFalse);
      expect(summary.totalIncomeInr, 2500);
      expect(summary.totalExpenseInr, 600);
      expect(summary.cashSurplusInr, 1900);
      expect(summary.monthlyBreakdowns.length, 2);
      expect(summary.monthlyBreakdowns.first.month, 6);
      expect(summary.monthlyBreakdowns.first.cashSurplusInr, 900);
    });
  });

  group('RuleBasedGuidanceService', () {
    const guidance = RuleBasedGuidanceService();

    test('recommends stage 1 for wantIdea with no completed stages', () {
      final profile = BusinessProfile.empty();
      final stage = guidance.recommendedNextStage(
        profile: profile,
        statuses: {},
      );
      expect(stage, 1);
    });

    test('skips stage 1 for haveIdea and recommends stage 2', () {
      final profile = BusinessProfile.empty().copyWith(
        businessStatus: BusinessStatus.haveIdea,
      );
      final stage = guidance.recommendedNextStage(
        profile: profile,
        statuses: {},
      );
      expect(stage, 2);
    });

    test('skips completed stages', () {
      final profile = BusinessProfile.empty();
      final stage = guidance.recommendedNextStage(
        profile: profile,
        statuses: {1: StageStatus.completed, 2: StageStatus.completed},
      );
      expect(stage, 3);
    });
  });

  group('CurrencyFormatter', () {
    test('formats INR with Indian grouping', () {
      expect(CurrencyFormatter.formatInr(10000), '₹10,000');
      expect(CurrencyFormatter.formatInr(200000), '₹2,00,000');
    });
  });

  group('LocalStorageService', () {
    test('persists and loads preferences, profile, and tasks', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorageService(prefs);

      const userPrefs = UserPreferences(
        languageCode: 'ta',
        assistanceMode: AssistanceMode.standard,
        onboardingCompleted: true,
      );
      await storage.savePreferences(userPrefs);
      final loadedPrefs = await storage.loadPreferences();
      expect(loadedPrefs.languageCode, 'ta');
      expect(loadedPrefs.assistanceMode, AssistanceMode.standard);
      expect(loadedPrefs.onboardingCompleted, isTrue);

      final profile = BusinessProfile.empty().copyWith(
        ownerName: 'Kaviya',
        location: 'Madurai',
      );
      await storage.saveBusinessProfile(profile);
      final loadedProfile = await storage.loadBusinessProfile();
      expect(loadedProfile.ownerName, 'Kaviya');
      expect(loadedProfile.location, 'Madurai');

      final now = DateTime(2026, 6, 1);
      await storage.saveTasks([
        BusinessTask(
          id: 't1',
          title: 'Check suppliers',
          description: 'Visit market',
          priority: TaskPriority.high,
          isCompleted: false,
          createdAt: now,
          updatedAt: now,
        ),
      ]);
      final loadedTasks = await storage.loadTasks();
      expect(loadedTasks.length, 1);
      expect(loadedTasks.first.title, 'Check suppliers');
    });
  });
}
