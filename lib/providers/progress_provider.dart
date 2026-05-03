import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StudyProgress {
  final int totalAnswered;
  final int correctAnswers;
  final int sessionCount;
  final Map<String, int> categoryCorrect;
  final Map<String, int> categoryTotal;

  const StudyProgress({
    this.totalAnswered = 0,
    this.correctAnswers = 0,
    this.sessionCount = 0,
    this.categoryCorrect = const {},
    this.categoryTotal = const {},
  });

  double get accuracy =>
      totalAnswered == 0 ? 0.0 : correctAnswers / totalAnswered;

  StudyProgress copyWith({
    int? totalAnswered,
    int? correctAnswers,
    int? sessionCount,
    Map<String, int>? categoryCorrect,
    Map<String, int>? categoryTotal,
  }) =>
      StudyProgress(
        totalAnswered: totalAnswered ?? this.totalAnswered,
        correctAnswers: correctAnswers ?? this.correctAnswers,
        sessionCount: sessionCount ?? this.sessionCount,
        categoryCorrect: categoryCorrect ?? this.categoryCorrect,
        categoryTotal: categoryTotal ?? this.categoryTotal,
      );
}

class ProgressNotifier extends StateNotifier<StudyProgress> {
  ProgressNotifier() : super(const StudyProgress()) {
    _load();
  }

  static const _boxName = 'study_progress';

  void _load() {
    final box = Hive.box(_boxName);
    final catCorrect = Map<String, int>.from(
        (box.get('categoryCorrect', defaultValue: <String, dynamic>{}) as Map)
            .map((k, v) => MapEntry(k.toString(), (v as int?) ?? 0)));
    final catTotal = Map<String, int>.from(
        (box.get('categoryTotal', defaultValue: <String, dynamic>{}) as Map)
            .map((k, v) => MapEntry(k.toString(), (v as int?) ?? 0)));
    state = StudyProgress(
      totalAnswered: box.get('totalAnswered', defaultValue: 0) as int,
      correctAnswers: box.get('correctAnswers', defaultValue: 0) as int,
      sessionCount: box.get('sessionCount', defaultValue: 0) as int,
      categoryCorrect: catCorrect,
      categoryTotal: catTotal,
    );
  }

  Future<void> recordAnswer(String category, bool correct) async {
    final box = Hive.box(_boxName);
    final catCorrect = Map<String, int>.from(state.categoryCorrect);
    final catTotal = Map<String, int>.from(state.categoryTotal);
    catTotal[category] = (catTotal[category] ?? 0) + 1;
    if (correct) catCorrect[category] = (catCorrect[category] ?? 0) + 1;

    state = state.copyWith(
      totalAnswered: state.totalAnswered + 1,
      correctAnswers: state.correctAnswers + (correct ? 1 : 0),
      categoryCorrect: catCorrect,
      categoryTotal: catTotal,
    );
    await box.put('totalAnswered', state.totalAnswered);
    await box.put('correctAnswers', state.correctAnswers);
    await box.put('categoryCorrect', catCorrect);
    await box.put('categoryTotal', catTotal);
  }

  Future<void> incrementSession() async {
    final box = Hive.box(_boxName);
    state = state.copyWith(sessionCount: state.sessionCount + 1);
    await box.put('sessionCount', state.sessionCount);
  }

  Future<void> reset() async {
    final box = Hive.box(_boxName);
    await box.clear();
    state = const StudyProgress();
  }
}

final progressProvider =
    StateNotifierProvider<ProgressNotifier, StudyProgress>(
        (_) => ProgressNotifier());
