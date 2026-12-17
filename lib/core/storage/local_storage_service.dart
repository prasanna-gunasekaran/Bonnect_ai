import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/business_profile.dart';
import '../models/business_stage.dart';
import '../models/business_task.dart';
import '../models/financial_models.dart';
import '../models/user_profile.dart';

/// Abstract storage repository prepared for future Supabase/backend sync.
abstract class AppStorageRepository {
  Future<UserPreferences> loadPreferences();
  Future<void> savePreferences(UserPreferences prefs);

  Future<BusinessProfile> loadBusinessProfile();
  Future<void> saveBusinessProfile(BusinessProfile profile);

  Future<Map<int, StageStatus>> loadStageStatuses();
  Future<void> saveStageStatuses(Map<int, StageStatus> statuses);

  Future<Map<int, String>> loadStageNotes();
  Future<void> saveStageNotes(Map<int, String> notes);

  Future<List<BusinessTask>> loadTasks();
  Future<void> saveTasks(List<BusinessTask> tasks);

  Future<List<BusinessMilestone>> loadMilestones();
  Future<void> saveMilestones(List<BusinessMilestone> milestones);

  Future<Set<String>> loadSavedNetworkIds();
  Future<void> saveSavedNetworkIds(Set<String> ids);

  Future<Set<String>> loadSavedStrategyIds();
  Future<void> saveSavedStrategyIds(Set<String> ids);

  Future<Set<String>> loadCompletedStrategyIds();
  Future<void> saveCompletedStrategyIds(Set<String> ids);

  Future<List<FinancialTransaction>> loadTransactions();
  Future<void> saveTransactions(List<FinancialTransaction> transactions);

  Future<void> clearAll();
}

/// Phase 1 local storage implementation backed by SharedPreferences.
class LocalStorageService implements AppStorageRepository {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _kPreferences = 'bconnect_preferences_v1';
  static const _kBusinessProfile = 'bconnect_business_profile_v1';
  static const _kStageStatuses = 'bconnect_stage_statuses_v1';
  static const _kStageNotes = 'bconnect_stage_notes_v1';
  static const _kTasks = 'bconnect_tasks_v1';
  static const _kMilestones = 'bconnect_milestones_v1';
  static const _kSavedNetworkIds = 'bconnect_saved_network_ids_v1';
  static const _kSavedStrategyIds = 'bconnect_saved_strategy_ids_v1';
  static const _kCompletedStrategyIds = 'bconnect_completed_strategy_ids_v1';
  static const _kTransactions = 'bconnect_transactions_v1';

  @override
  Future<UserPreferences> loadPreferences() async {
    final raw = _prefs.getString(_kPreferences);
    if (raw == null || raw.isEmpty) return const UserPreferences();
    try {
      return UserPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const UserPreferences();
    }
  }

  @override
  Future<void> savePreferences(UserPreferences prefs) async {
    await _prefs.setString(_kPreferences, jsonEncode(prefs.toJson()));
  }

  @override
  Future<BusinessProfile> loadBusinessProfile() async {
    final raw = _prefs.getString(_kBusinessProfile);
    if (raw == null || raw.isEmpty) return BusinessProfile.empty();
    try {
      return BusinessProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return BusinessProfile.empty();
    }
  }

  @override
  Future<void> saveBusinessProfile(BusinessProfile profile) async {
    await _prefs.setString(_kBusinessProfile, jsonEncode(profile.toJson()));
  }

  @override
  Future<Map<int, StageStatus>> loadStageStatuses() async {
    final raw = _prefs.getString(_kStageStatuses);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (key, value) => MapEntry(
          int.parse(key),
          StageStatus.values.firstWhere(
            (s) => s.name == value,
            orElse: () => StageStatus.notStarted,
          ),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> saveStageStatuses(Map<int, StageStatus> statuses) async {
    final encoded = statuses.map((k, v) => MapEntry(k.toString(), v.name));
    await _prefs.setString(_kStageStatuses, jsonEncode(encoded));
  }

  @override
  Future<Map<int, String>> loadStageNotes() async {
    final raw = _prefs.getString(_kStageNotes);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(int.parse(k), v as String));
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> saveStageNotes(Map<int, String> notes) async {
    final encoded = notes.map((k, v) => MapEntry(k.toString(), v));
    await _prefs.setString(_kStageNotes, jsonEncode(encoded));
  }

  @override
  Future<List<BusinessTask>> loadTasks() async {
    final raw = _prefs.getString(_kTasks);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => BusinessTask.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveTasks(List<BusinessTask> tasks) async {
    await _prefs.setString(
      _kTasks,
      jsonEncode(tasks.map((t) => t.toJson()).toList()),
    );
  }

  @override
  Future<List<BusinessMilestone>> loadMilestones() async {
    final raw = _prefs.getString(_kMilestones);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => BusinessMilestone.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveMilestones(List<BusinessMilestone> milestones) async {
    await _prefs.setString(
      _kMilestones,
      jsonEncode(milestones.map((m) => m.toJson()).toList()),
    );
  }

  @override
  Future<Set<String>> loadSavedNetworkIds() async {
    final list = _prefs.getStringList(_kSavedNetworkIds);
    return list?.toSet() ?? {};
  }

  @override
  Future<void> saveSavedNetworkIds(Set<String> ids) async {
    await _prefs.setStringList(_kSavedNetworkIds, ids.toList());
  }

  @override
  Future<Set<String>> loadSavedStrategyIds() async {
    final list = _prefs.getStringList(_kSavedStrategyIds);
    return list?.toSet() ?? {};
  }

  @override
  Future<void> saveSavedStrategyIds(Set<String> ids) async {
    await _prefs.setStringList(_kSavedStrategyIds, ids.toList());
  }

  @override
  Future<Set<String>> loadCompletedStrategyIds() async {
    final list = _prefs.getStringList(_kCompletedStrategyIds);
    return list?.toSet() ?? {};
  }

  @override
  Future<void> saveCompletedStrategyIds(Set<String> ids) async {
    await _prefs.setStringList(_kCompletedStrategyIds, ids.toList());
  }

  @override
  Future<List<FinancialTransaction>> loadTransactions() async {
    final raw = _prefs.getString(_kTransactions);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => FinancialTransaction.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveTransactions(List<FinancialTransaction> transactions) async {
    await _prefs.setString(
      _kTransactions,
      jsonEncode(transactions.map((t) => t.toJson()).toList()),
    );
  }

  @override
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
