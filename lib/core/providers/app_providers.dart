import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/business_profile.dart';
import '../models/business_stage.dart';
import '../models/business_strategy.dart';
import '../models/business_task.dart';
import '../models/financial_models.dart';
import '../models/network_recommendation.dart';
import '../models/user_profile.dart';
import '../services/ai_service_interfaces.dart';
import '../services/connectivity_service.dart';
import '../services/demo_data_provider.dart';
import '../storage/local_storage_service.dart';

const _uuid = Uuid();

/// Overridden in main() with initialized LocalStorageService.
final storageRepositoryProvider = Provider<AppStorageRepository>((ref) {
  throw UnimplementedError('storageRepositoryProvider must be overridden');
});

/// Preloaded initial state container for instant startup without flicker.
class InitialAppData {
  const InitialAppData({
    required this.preferences,
    required this.profile,
    required this.stageStatuses,
    required this.stageNotes,
    required this.tasks,
    required this.milestones,
    required this.savedNetworkIds,
    required this.savedStrategyIds,
    required this.completedStrategyIds,
    required this.transactions,
  });

  final UserPreferences preferences;
  final BusinessProfile profile;
  final Map<int, StageStatus> stageStatuses;
  final Map<int, String> stageNotes;
  final List<BusinessTask> tasks;
  final List<BusinessMilestone> milestones;
  final Set<String> savedNetworkIds;
  final Set<String> savedStrategyIds;
  final Set<String> completedStrategyIds;
  final List<FinancialTransaction> transactions;

  static Future<InitialAppData> load(AppStorageRepository storage) async {
    final results = await Future.wait([
      storage.loadPreferences(),
      storage.loadBusinessProfile(),
      storage.loadStageStatuses(),
      storage.loadStageNotes(),
      storage.loadTasks(),
      storage.loadMilestones(),
      storage.loadSavedNetworkIds(),
      storage.loadSavedStrategyIds(),
      storage.loadCompletedStrategyIds(),
      storage.loadTransactions(),
    ]);

    return InitialAppData(
      preferences: results[0] as UserPreferences,
      profile: results[1] as BusinessProfile,
      stageStatuses: results[2] as Map<int, StageStatus>,
      stageNotes: results[3] as Map<int, String>,
      tasks: results[4] as List<BusinessTask>,
      milestones: results[5] as List<BusinessMilestone>,
      savedNetworkIds: results[6] as Set<String>,
      savedStrategyIds: results[7] as Set<String>,
      completedStrategyIds: results[8] as Set<String>,
      transactions: results[9] as List<FinancialTransaction>,
    );
  }
}

final initialAppDataProvider = Provider<InitialAppData>((ref) {
  throw UnimplementedError('initialAppDataProvider must be overridden');
});

// ---------------------------------------------------------------------------
// Preferences Notifier
// ---------------------------------------------------------------------------
class PreferencesNotifier extends Notifier<UserPreferences> {
  @override
  UserPreferences build() => ref.read(initialAppDataProvider).preferences;

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> setLanguage(String languageCode) async {
    state = state.copyWith(languageCode: languageCode);
    await _storage.savePreferences(state);
  }

  Future<void> setAssistanceMode(AssistanceMode mode) async {
    state = state.copyWith(assistanceMode: mode);
    await _storage.savePreferences(state);
  }

  Future<void> setTextScaleFactor(double factor) async {
    state = state.copyWith(textScaleFactor: factor);
    await _storage.savePreferences(state);
  }

  Future<void> setReduceMotion(bool value) async {
    state = state.copyWith(reduceMotion: value);
    await _storage.savePreferences(state);
  }

  Future<void> setOnboardingStep(int step) async {
    state = state.copyWith(onboardingStep: step);
    await _storage.savePreferences(state);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingCompleted: true, onboardingStep: 0);
    await _storage.savePreferences(state);
  }

  Future<void> resetToDefault() async {
    state = const UserPreferences();
    await _storage.savePreferences(state);
  }
}

final preferencesProvider =
    NotifierProvider<PreferencesNotifier, UserPreferences>(
      PreferencesNotifier.new,
    );

// ---------------------------------------------------------------------------
// Shared Business Profile Notifier
// ---------------------------------------------------------------------------
class BusinessProfileNotifier extends Notifier<BusinessProfile> {
  @override
  BusinessProfile build() => ref.read(initialAppDataProvider).profile;

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> updateProfile(BusinessProfile updated) async {
    state = updated.copyWith(updatedAt: DateTime.now());
    await _storage.saveBusinessProfile(state);
  }

  Future<void> reset() async {
    state = BusinessProfile.empty();
    await _storage.saveBusinessProfile(state);
  }
}

final businessProfileProvider =
    NotifierProvider<BusinessProfileNotifier, BusinessProfile>(
      BusinessProfileNotifier.new,
    );

// ---------------------------------------------------------------------------
// Business Journey Stages Notifier
// ---------------------------------------------------------------------------
class StageState {
  const StageState({required this.statuses, required this.notes});
  final Map<int, StageStatus> statuses;
  final Map<int, String> notes;
}

class StagesNotifier extends Notifier<StageState> {
  @override
  StageState build() {
    final init = ref.read(initialAppDataProvider);
    return StageState(statuses: init.stageStatuses, notes: init.stageNotes);
  }

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> setStageStatus(int stageNumber, StageStatus status) async {
    final updated = Map<int, StageStatus>.from(state.statuses)
      ..[stageNumber] = status;
    state = StageState(statuses: updated, notes: state.notes);
    await _storage.saveStageStatuses(updated);
  }

  Future<void> setStageNotes(int stageNumber, String note) async {
    final updated = Map<int, String>.from(state.notes)..[stageNumber] = note;
    state = StageState(statuses: state.statuses, notes: updated);
    await _storage.saveStageNotes(updated);
  }

  Future<void> reset() async {
    state = const StageState(statuses: {}, notes: {});
    await _storage.saveStageStatuses({});
    await _storage.saveStageNotes({});
  }
}

final stagesProvider = NotifierProvider<StagesNotifier, StageState>(
  StagesNotifier.new,
);

final businessStagesListProvider = Provider<List<BusinessStage>>((ref) {
  final stageState = ref.watch(stagesProvider);
  return DemoDataProvider.buildStages(stageState.statuses, stageState.notes);
});

final recommendedStageProvider = Provider<int>((ref) {
  final profile = ref.watch(businessProfileProvider);
  final stageState = ref.watch(stagesProvider);
  return const RuleBasedGuidanceService().recommendedNextStage(
    profile: profile,
    statuses: stageState.statuses,
  );
});

// ---------------------------------------------------------------------------
// Tasks & Milestones Notifiers
// ---------------------------------------------------------------------------
class TasksNotifier extends Notifier<List<BusinessTask>> {
  @override
  List<BusinessTask> build() => ref.read(initialAppDataProvider).tasks;

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> addTask({
    required String title,
    String description = '',
    TaskPriority priority = TaskPriority.medium,
    DateTime? dueDate,
    int? stageNumber,
  }) async {
    final now = DateTime.now();
    final task = BusinessTask(
      id: _uuid.v4(),
      title: title,
      description: description,
      priority: priority,
      isCompleted: false,
      createdAt: now,
      updatedAt: now,
      dueDate: dueDate,
      stageNumber: stageNumber,
    );
    state = [task, ...state];
    await _storage.saveTasks(state);
  }

  Future<void> updateTask(BusinessTask updated) async {
    state = [
      for (final t in state)
        if (t.id == updated.id)
          updated.copyWith(updatedAt: DateTime.now())
        else
          t,
    ];
    await _storage.saveTasks(state);
  }

  Future<void> toggleComplete(String taskId) async {
    state = [
      for (final t in state)
        if (t.id == taskId)
          t.copyWith(isCompleted: !t.isCompleted, updatedAt: DateTime.now())
        else
          t,
    ];
    await _storage.saveTasks(state);
  }

  Future<void> deleteTask(String taskId) async {
    state = state.where((t) => t.id != taskId).toList();
    await _storage.saveTasks(state);
  }

  Future<void> reset() async {
    state = [];
    await _storage.saveTasks([]);
  }
}

final tasksProvider = NotifierProvider<TasksNotifier, List<BusinessTask>>(
  TasksNotifier.new,
);

// ---------------------------------------------------------------------------
// Network Discovery Notifier (Phase 1 Demo + Saved IDs)
// ---------------------------------------------------------------------------
class NetworkNotifier extends Notifier<List<NetworkRecommendation>> {
  @override
  List<NetworkRecommendation> build() {
    final savedIds = ref.read(initialAppDataProvider).savedNetworkIds;
    return DemoDataProvider.demoNetworkRecords
        .map((r) => r.copyWith(isSaved: savedIds.contains(r.id)))
        .toList();
  }

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> toggleSave(String id) async {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(isSaved: !item.isSaved) else item,
    ];
    final savedIds = state.where((e) => e.isSaved).map((e) => e.id).toSet();
    await _storage.saveSavedNetworkIds(savedIds);
  }

  Future<void> reset() async {
    state = DemoDataProvider.demoNetworkRecords;
    await _storage.saveSavedNetworkIds({});
  }
}

final networkProvider =
    NotifierProvider<NetworkNotifier, List<NetworkRecommendation>>(
      NetworkNotifier.new,
    );

// ---------------------------------------------------------------------------
// Grow My Business Strategies Notifier
// ---------------------------------------------------------------------------
class StrategiesNotifier extends Notifier<List<BusinessStrategy>> {
  @override
  List<BusinessStrategy> build() {
    final init = ref.read(initialAppDataProvider);
    return DemoDataProvider.sampleStrategies
        .map(
          (s) => s.copyWith(
            isSaved: init.savedStrategyIds.contains(s.id),
            isCompleted: init.completedStrategyIds.contains(s.id),
          ),
        )
        .toList();
  }

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> toggleSaved(String id) async {
    state = [
      for (final s in state)
        if (s.id == id) s.copyWith(isSaved: !s.isSaved) else s,
    ];
    await _storage.saveSavedStrategyIds(
      state.where((s) => s.isSaved).map((s) => s.id).toSet(),
    );
  }

  Future<void> toggleCompleted(String id) async {
    state = [
      for (final s in state)
        if (s.id == id) s.copyWith(isCompleted: !s.isCompleted) else s,
    ];
    await _storage.saveCompletedStrategyIds(
      state.where((s) => s.isCompleted).map((s) => s.id).toSet(),
    );
  }

  Future<void> reset() async {
    state = DemoDataProvider.sampleStrategies;
    await _storage.saveSavedStrategyIds({});
    await _storage.saveCompletedStrategyIds({});
  }
}

final strategiesProvider =
    NotifierProvider<StrategiesNotifier, List<BusinessStrategy>>(
      StrategiesNotifier.new,
    );

// ---------------------------------------------------------------------------
// Financial Transactions & Summary Providers
// ---------------------------------------------------------------------------
class TransactionsNotifier extends Notifier<List<FinancialTransaction>> {
  @override
  List<FinancialTransaction> build() =>
      ref.read(initialAppDataProvider).transactions;

  AppStorageRepository get _storage => ref.read(storageRepositoryProvider);

  Future<void> addTransaction({
    required double amountInr,
    required String category,
    required String description,
    required DateTime date,
    required TransactionType type,
  }) async {
    final tx = FinancialTransaction(
      id: _uuid.v4(),
      amountInr: amountInr,
      category: category,
      description: description,
      date: date,
      type: type,
      createdAt: DateTime.now(),
    );
    state = [tx, ...state]..sort((a, b) => b.date.compareTo(a.date));
    await _storage.saveTransactions(state);
  }

  Future<void> updateTransaction(FinancialTransaction updated) async {
    state = [
      for (final tx in state)
        if (tx.id == updated.id) updated else tx,
    ]..sort((a, b) => b.date.compareTo(a.date));
    await _storage.saveTransactions(state);
  }

  Future<void> deleteTransaction(String id) async {
    state = state.where((tx) => tx.id != id).toList();
    await _storage.saveTransactions(state);
  }

  Future<void> reset() async {
    state = [];
    await _storage.saveTransactions([]);
  }
}

final transactionsProvider =
    NotifierProvider<TransactionsNotifier, List<FinancialTransaction>>(
      TransactionsNotifier.new,
    );

final financialSummaryProvider = Provider<FinancialSummary>((ref) {
  final transactions = ref.watch(transactionsProvider);
  return const FinancialCalculationService().summarize(transactions);
});

// ---------------------------------------------------------------------------
// Connectivity & Reset Helper
// ---------------------------------------------------------------------------
final connectivityProvider = StreamProvider<bool>((ref) {
  return watchOnlineStatus();
});

final speechToTextServiceProvider = Provider<SpeechToTextService>((ref) {
  return Phase1SpeechToTextStub();
});

final textToSpeechServiceProvider = Provider<TextToSpeechService>((ref) {
  return Phase1TextToSpeechStub();
});
