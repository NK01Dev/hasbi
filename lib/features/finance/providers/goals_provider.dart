import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/session_provider.dart';
import '../data/models/finance_enums.dart';
import '../data/models/goal_model.dart';
import '../domain/repositories/finance_repository.dart';
import 'finance_provider.dart';

part 'goals_provider.g.dart';

// --- State Class ---
class GoalsState {
  final List<GoalModel> goals;
  final bool isLoading;

  const GoalsState({required this.goals, this.isLoading = false});

  double get totalSaved =>
      goals.fold(0.0, (sum, item) => sum + item.currentAmount);
  double get totalTarget =>
      goals.fold(0.0, (sum, item) => sum + item.targetAmount);

  GoalsState copyWith({List<GoalModel>? goals, bool? isLoading}) {
    return GoalsState(
      goals: goals ?? this.goals,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// --- Notifier Class ---
@riverpod
class GoalsNotifier extends _$GoalsNotifier {
  late FinanceRepository _repository;
  String? _userId;

  @override
  GoalsState build() {
    _repository = ref.watch(financeRepositoryProvider);
    _userId = ref.watch(currentUserIdProvider);
    if (_userId != null) {
      Future.microtask(() => fetchGoals());
    }
    return const GoalsState(goals: []);
  }

  Future<void> fetchGoals() async {
    final userId = _userId;
    if (userId == null) {
      debugPrint("fetchGoals aborted: userId is null");
      return;
    }
    state = state.copyWith(isLoading: true);
    try {
      final goals = await _repository.getGoals(userId);
      debugPrint("fetchGoals success: fetched ${goals.length} goals");
      state = state.copyWith(goals: goals, isLoading: false);
    } catch (e) {
      debugPrint("Error fetching goals: $e");
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> addGoal({
    required String title,
    required double target,
    required DateTime deadline,
    required String categoryId,
  }) async {
    final userId = _userId;
    if (userId == null) {
      throw Exception("User not authenticated");
    }

    final newGoal = GoalModel(
      id: '',
      userId: userId,
      title: title,
      targetAmount: target,
      currentAmount: 0.0,
      deadline: deadline,
      status: GoalStatus.active,
      categoryId: categoryId,
    );

    try {
      await _repository.addGoal(newGoal);
      await fetchGoals();
    } catch (e) {
      debugPrint("Error adding goal: $e");
      rethrow;
    }
  }

  Future<void> updateGoal(GoalModel updatedGoal) async {
    try {
      await _repository.updateGoal(updatedGoal);
      await fetchGoals();
    } catch (e) {
      debugPrint("Error updating goal: $e");
      rethrow;
    }
  }

  Future<void> deleteGoal(String id) async {
    try {
      await _repository.deleteGoal(id);
      await fetchGoals();
    } catch (e) {
      debugPrint("Error deleting goal: $e");
      rethrow;
    }
  }

  /// Record a monetary contribution toward a financial goal via the
  /// consolidated API backend.
  Future<void> contributeToGoal({
    required String goalId,
    required double amount,
  }) async {
    final userId = _userId;
    if (userId == null) {
      throw Exception("User not authenticated");
    }

    try {
      await _repository.contributeToGoal(
        goalId: goalId,
        userId: userId,
        amount: amount,
      );
      await fetchGoals();
    } catch (e) {
      debugPrint("Error contributing to goal: $e");
      rethrow;
    }
  }
}
